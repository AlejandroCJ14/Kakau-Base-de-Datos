select current_database();

--1 stock por articulo
select
	a.nombre,
	sum(m.cantidad_gramos * tm.factor ) as stock_gramos
from produccion.movimiento_inventario m
join produccion.tipo_movimiento tm 
on m.id_tipo_movimiento = tm.id_tipo_movimiento 
join produccion.lote_articulo l
on m.id_lote  = l.id_lote 
join produccion.articulo a
on l.id_articulo  = a.id_articulo 
group by a.id_articulo, a.nombre
order by stock_gramos desc;


--2 consumo por tanda
select
    m.id_movimiento,
    l.codigo_lote,
    t.codigo_tanda,
    m.cantidad_gramos
from produccion.movimiento_inventario m
join produccion.tanda t
    on m.id_tanda = t.id_tanda
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
where m.id_tipo_movimiento = 2
order by t.codigo_tanda, m.id_movimiento;


--3 costo por ingrediente
select
    t.codigo_tanda,
    a.nombre as ingrediente,
    m.cantidad_gramos,
    ct.costo_unitario_aplicado,
    m.cantidad_gramos * ct.costo_unitario_aplicado AS costo_total
from produccion.consumo_tanda ct
join produccion.movimiento_inventario m
    on ct.id_movimiento = m.id_movimiento
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.articulo a
    on l.id_articulo = a.id_articulo
join produccion.tanda t
    on m.id_tanda = t.id_tanda
order by t.codigo_tanda, costo_total desc;


--4 costo total de ingredientes
select
    m.id_tanda,
    round(sum(m.cantidad_gramos * ct.costo_unitario_aplicado),2) AS costo_ingredientes
from produccion.consumo_tanda ct
join produccion.movimiento_inventario m
    on ct.id_movimiento = m.id_movimiento
group by m.id_tanda
order by m.id_tanda;


--5 duracion de cada proceso en min
select
	t.codigo_tanda,
	p.nombre as proceso,
    m.nombre as maquina,
    ep.fecha_inicio,
    ep.fecha_fin,
    extract(EPOCH from (ep.fecha_fin - ep.fecha_inicio)) / 60 as duracion_minutos -- para facilitar calculos futuros
from produccion.ejecucion_proceso ep
join produccion.tanda t
    on ep.id_tanda = t.id_tanda
join produccion.proceso p
    on ep.id_proceso = p.id_proceso
left join produccion.maquina m
    on ep.id_maquina = m.id_maquina
order by t.codigo_tanda, ep.fecha_inicio;

--6 calcular merma
select
    m.id_tanda,
    coalesce (sum(cantidad_gramos) filter (where id_tipo_movimiento = 2),0) as cantidad_consumida,
	coalesce (sum(cantidad_gramos) filter (where id_tipo_movimiento = 3),0) as cantidad_producida,
	coalesce (sum(cantidad_gramos) filter (where id_tipo_movimiento = 10),0) as sobrante_recuperable,
	coalesce (sum(cantidad_gramos) filter (where id_tipo_movimiento = 2),0) - coalesce (sum(cantidad_gramos) filter (where id_tipo_movimiento IN (3, 10)),0) as merma_gramos
from produccion.movimiento_inventario m
join produccion.tanda t
	on m.id_tanda = t.id_tanda 
where t.estado = 'Completada'
group by m.id_tanda
order by m.id_tanda;


--7 unidades empaquetadas disponibles
select
    l.codigo_lote,
    p.nombre AS presentacion,
    p.peso_gramos,
    sum(m.cantidad_gramos * tm.factor) as stock_gramos,
    sum(m.cantidad_gramos * tm.factor) / p.peso_gramos as unidades_disponibles
from produccion.movimiento_inventario m
join produccion.tipo_movimiento tm
    on m.id_tipo_movimiento = tm.id_tipo_movimiento
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.presentacion p
    on m.id_presentacion = p.id_presentacion
group by
    l.codigo_lote,
    p.id_presentacion,
    p.nombre,
    p.peso_gramos
    order by l.codigo_lote , p.peso_gramos;


--8 calcular costo unitario de fabricacion
select
    t.codigo_tanda,
    a.nombre as producto,
    p.nombre as presentacion,
    p.peso_gramos,
    round(l.costo_unitario_gramo * p.peso_gramos, 2) as costo_chocolate,
    m.costo_empaque_aplicado as costo_empaque,
    round(l.costo_unitario_gramo * p.peso_gramos + m.costo_empaque_aplicado, 2) as costo_unitario_total
from produccion.movimiento_inventario m
join produccion.tanda t
    on m.id_tanda = t.id_tanda
join produccion.lote_articulo l
   on m.id_lote = l.id_lote
join produccion.articulo a
   on l.id_articulo = a.id_articulo
join produccion.presentacion p
   on m.id_presentacion = p.id_presentacion
where m.id_tipo_movimiento = 8
order by t.codigo_tanda, p.peso_gramos;


--9 consulta rentabilidad estimada
select
    t.codigo_tanda,
    a.nombre as producto,
    p.nombre as presentacion,
    p.peso_gramos,
    round(l.costo_unitario_gramo * p.peso_gramos + m.costo_empaque_aplicado, 2) as costo_total,
    pr.precio as precio_referencia,
    round(pr.precio - (l.costo_unitario_gramo * p.peso_gramos + m.costo_empaque_aplicado), 2) as ganancia_estimada,
    round((pr.precio - (l.costo_unitario_gramo * p.peso_gramos + m.costo_empaque_aplicado)) / pr.precio * 100, 2) AS margen_porcentaje
from produccion.movimiento_inventario m
join produccion.tanda t
    on m.id_tanda = t.id_tanda
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.articulo a
    on l.id_articulo = a.id_articulo
join produccion.presentacion p
    on m.id_presentacion = p.id_presentacion
left join produccion.precio_referencia pr
    on p.id_presentacion = pr.id_presentacion
    and pr.fecha_vigencia = (
        select max(pr2.fecha_vigencia)
        from produccion.precio_referencia pr2
        where pr2.id_presentacion = p.id_presentacion
            and pr2.fecha_vigencia <= DATE '2027-01-11'
    )
where m.id_tipo_movimiento = 8
order by t.codigo_tanda, p.peso_gramos;


--10 cantidad teorica de produccion
select
    a.nombre as producto,
    r.version,
    min(s.tandas_posibles) as tandas_maximas,
    sum(s.cantidad_requerida) as gramos_por_tanda,
    min(s.tandas_posibles) * sum(s.cantidad_requerida) as produccion_teorica_g,
    min(s.tandas_posibles) * sum(s.cantidad_requerida) / 1000 as produccion_teorica_kg
    from (
    	select
        	dr.id_receta,
        	dr.id_ingrediente,
        	dr.cantidad_gramos as cantidad_requerida,
        	floor(coalesce(sum(m.cantidad_gramos * tm.factor), 0) / dr.cantidad_gramos) as tandas_posibles
    		from produccion.detalle_receta dr
    		left join produccion.lote_articulo l
        		on dr.id_ingrediente = l.id_articulo
        		and l.fecha_ingreso <= DATE '2027-01-11'
        		and l.fecha_vencimiento >= DATE '2027-01-11'
    		left join produccion.movimiento_inventario m
        		on l.id_lote = m.id_lote
        		and m.fecha_movimiento::date <= DATE '2027-01-11'
        		and m.id_presentacion is null
    		left join produccion.tipo_movimiento tm
        		on m.id_tipo_movimiento = tm.id_tipo_movimiento
    		group by
        		dr.id_receta,
        		dr.id_ingrediente,
        		dr.cantidad_gramos
        ) as s
join produccion.receta r
    on s.id_receta = r.id_receta
join produccion.articulo a
    on r.id_producto = a.id_articulo
where r.activa = true
    and a.activo = true
group by r.id_receta, a.nombre, r.version
order by tandas_maximas desc, producto asc;


--11 costo total de fabricacion por tanda
select
    t.codigo_tanda,
    coalesce(ci.costo_ingredientes, 0) AS costo_ingredientes,
    coalesce(ca.costos_adicionales, 0) AS costos_adicionales,
    coalesce(ci.costo_ingredientes, 0) + coalesce(ca.costos_adicionales, 0) AS costo_total_fabricacion
from produccion.tanda t
left join (
    select
        m.id_tanda,
        sum(m.cantidad_gramos * ct.costo_unitario_aplicado) as costo_ingredientes
    from produccion.consumo_tanda ct
    join produccion.movimiento_inventario m
        on ct.id_movimiento = m.id_movimiento
    group by m.id_tanda
    ) as ci
    on t.id_tanda = ci.id_tanda
left join (
    select
        id_tanda,
        sum(importe) as costos_adicionales
    from produccion.costo_adicional_tanda
    group by id_tanda
) as ca
    on t.id_tanda = ca.id_tanda
where t.estado = 'Completada'
order by t.codigo_tanda;


--12 rendimiento y porcentaje de merma por tanda
select
    t.codigo_tanda,
    s.cantidad_consumida,
    s.cantidad_producida,
    s.sobrante_recuperable,
    round(s.cantidad_producida / nullif(s.cantidad_consumida, 0) * 100, 2) as rendimiento_producto,
    round(s.sobrante_recuperable / nullif(s.cantidad_consumida, 0) * 100, 2) as porcentaje_sobrante,
    round((s.cantidad_producida + s.sobrante_recuperable) / nullif(s.cantidad_consumida, 0) * 100, 2) as rendimiento_total,
    round((s.cantidad_consumida - s.cantidad_producida - s.sobrante_recuperable) / nullif(s.cantidad_consumida, 0) * 100, 2) as porcentaje_merma
from (
    select
        id_tanda,
        coalesce(sum(cantidad_gramos) filter (where id_tipo_movimiento = 2), 0) as cantidad_consumida,
        coalesce(sum(cantidad_gramos) filter (where id_tipo_movimiento = 3), 0) as cantidad_producida,
        coalesce(sum(cantidad_gramos) filter (where id_tipo_movimiento = 10), 0) as sobrante_recuperable
    from produccion.movimiento_inventario
    group by id_tanda
) as s
join produccion.tanda t
    on s.id_tanda = t.id_tanda
where t.estado = 'Completada'
order by t.codigo_tanda;


--13 cumplimiento de las ordenes de produccion
select
    op.codigo_orden,
    a.nombre as producto,
    op.cantidad_objetivo_gramos,
    coalesce(sum(m.cantidad_gramos), 0) as cantidad_producida,
    op.cantidad_objetivo_gramos - coalesce(sum(m.cantidad_gramos), 0) as diferencia_gramos,
    round(coalesce(sum(m.cantidad_gramos), 0) / op.cantidad_objetivo_gramos * 100, 2) as porcentaje_cumplimiento,
    op.estado
from produccion.orden_produccion op
join produccion.receta r
    on op.id_receta = r.id_receta
join produccion.articulo a
    on r.id_producto = a.id_articulo
left join produccion.tanda t
    on op.id_orden = t.id_orden
    and t.estado = 'Completada'
left join produccion.movimiento_inventario m
    on t.id_tanda = m.id_tanda
    and m.id_tipo_movimiento = 3
group by
    op.id_orden,
    op.codigo_orden,
    a.nombre,
    op.cantidad_objetivo_gramos,
    op.estado
order by op.codigo_orden ;


--14 inventario de ingredientes segun FEFO
select
    a.nombre as ingrediente,
    l.codigo_lote,
    l.fecha_vencimiento,
    l.fecha_vencimiento - DATE '2027-01-11' as dias_para_vencer,
    sum(m.cantidad_gramos * tm.factor) as stock_gramos
from produccion.lote_articulo l
join produccion.articulo a
    on l.id_articulo = a.id_articulo
join produccion.ingrediente i
    on a.id_articulo = i.id_articulo
join produccion.movimiento_inventario m
    on l.id_lote = m.id_lote
join produccion.tipo_movimiento tm
    on m.id_tipo_movimiento = tm.id_tipo_movimiento
where l.fecha_vencimiento >= DATE '2027-01-11'
    and l.fecha_ingreso <= DATE '2027-01-11'
    and m.fecha_movimiento::date <= DATE '2027-01-11'
    and m.id_presentacion is null
group by
    a.id_articulo,
    a.nombre,
    l.id_lote,
    l.codigo_lote,
    l.fecha_vencimiento
having sum(m.cantidad_gramos * tm.factor) > 0
order by a.nombre, l.fecha_vencimiento;


--15 disponibilidad de ingredientes por receta
select
    r.id_receta,
    ap.nombre as producto,
    a.nombre as ingrediente,
    dr.cantidad_gramos as cantidad_requerida,
    coalesce(sum(m.cantidad_gramos * tm.factor), 0) as stock_disponible,
    case
        when coalesce(sum(m.cantidad_gramos * tm.factor), 0) >= dr.cantidad_gramos then 0
        else dr.cantidad_gramos - coalesce(sum(m.cantidad_gramos * tm.factor), 0) end as cantidad_faltante,
    case
        when coalesce(sum(m.cantidad_gramos * tm.factor), 0)
            >= dr.cantidad_gramos
        then 'Suficiente'
        else 'Insuficiente'
    end as disponibilidad
from produccion.detalle_receta dr
join produccion.receta r
    on dr.id_receta = r.id_receta
join produccion.articulo ap
    on r.id_producto = ap.id_articulo
join produccion.articulo a
    ON dr.id_ingrediente = a.id_articulo
left join produccion.lote_articulo l
    on dr.id_ingrediente = l.id_articulo
    and l.fecha_vencimiento >= DATE '2027-01-11'
    and l.fecha_ingreso <= DATE '2027-01-11'
left join produccion.movimiento_inventario m
    on l.id_lote = m.id_lote
    AND m.fecha_movimiento::date <= DATE '2027-01-11'
    and m.id_presentacion is null
left join produccion.tipo_movimiento tm
    on m.id_tipo_movimiento = tm.id_tipo_movimiento
where r.activa = true
    and ap.activo = true
-- Para consultar una receta específica: agregar AND r.id_receta = 1
group by
    r.id_receta,
    ap.nombre,
    dr.id_ingrediente,
    a.nombre,
    dr.cantidad_gramos
    order by ap.nombre, r.id_receta, a.nombre;


--16 comparacion de tiempos estimados y reales
select
    t.codigo_tanda,
    p.nombre as proceso,
    rp.tiempo_estimado_minutos,
    round(sum(extract(epoch from (ep.fecha_fin - ep.fecha_inicio)) / 60), 2) as tiempo_real_minutos,
    round(sum(extract(epoch from (ep.fecha_fin - ep.fecha_inicio)) / 60) - rp.tiempo_estimado_minutos, 2) as diferencia_minutos
from produccion.tanda t
join produccion.orden_produccion op
    on t.id_orden = op.id_orden
join produccion.receta_proceso rp
    on op.id_receta = rp.id_receta
join produccion.proceso p
    on rp.id_proceso = p.id_proceso
left join produccion.ejecucion_proceso ep
    on t.id_tanda = ep.id_tanda
    and rp.id_proceso = ep.id_proceso
where t.estado = 'Completada'
group by
    t.id_tanda,
    t.codigo_tanda,
    rp.id_receta_proceso,
    rp.orden,
    p.nombre,
    rp.tiempo_estimado_minutos
order by t.codigo_tanda, rp.orden;


--17 Historial de costos de empaquetado y precios
select
    a.nombre as producto,
    p.nombre as presentacion,
    p.peso_gramos,
    h.concepto,
    h.importe,
    h.fecha_vigencia
from (
    select
        id_presentacion,
        'Costo de empaque' as concepto,
        costo_unitario as importe,
        fecha_vigencia
    from produccion.costo_empaque
    
    union all

	select
        id_presentacion,
        'Precio de referencia' as concepto,
        precio as importe,
        fecha_vigencia
    from produccion.precio_referencia
) as h
join produccion.presentacion p
    on h.id_presentacion = p.id_presentacion
join produccion.articulo a
    on p.id_producto = a.id_articulo
order by
    a.nombre,
    p.peso_gramos,
    h.fecha_vigencia,
    h.concepto;

	
--18 Participacion del personal en la produccion
select
    concat_ws(' ', p.nombre, p.apellido) as persona,
    count(pp.id_ejecucion) as procesos_realizados,
    count(distinct ep.id_tanda) as tandas_participadas
from produccion.persona p
left join produccion.participacion_proceso pp
    on p.id_persona = pp.id_persona
left join produccion.ejecucion_proceso ep
    on pp.id_ejecucion = ep.id_ejecucion
group by
    p.id_persona,
    p.nombre,
    p.apellido
order by procesos_realizados desc;


--19 verificar existencias negativas
select
    l.codigo_lote,
    a.nombre,
    m.id_presentacion,
    sum(m.cantidad_gramos * tm.factor) AS stock_gramos
from produccion.movimiento_inventario m
join produccion.tipo_movimiento tm
    on m.id_tipo_movimiento = tm.id_tipo_movimiento
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.articulo a
    on l.id_articulo = a.id_articulo
group by
    l.id_lote,
    l.codigo_lote,
    a.nombre,
    m.id_presentacion
having sum(m.cantidad_gramos * tm.factor) < 0
order by stock_gramos ;


--20 verificar capacidad melangers
select
    t.codigo_tanda,
    m.nombre as maquina,
    t.cantidad_planificada_gramos,
    m.capacidad_gramos
from produccion.ejecucion_proceso ep
join produccion.tanda t
    on ep.id_tanda = t.id_tanda
join produccion.maquina m
    on ep.id_maquina = m.id_maquina
join produccion.proceso p
    on ep.id_proceso = p.id_proceso
where p.nombre = 'Refinado'
    and t.cantidad_planificada_gramos > m.capacidad_gramos
order by t.codigo_tanda, m.nombre ;


--21 validacion de empaquetado
select
    id_tanda,
    id_lote,
    sum(cantidad_gramos) filter (where id_tipo_movimiento = 9) as salida_granel,
    sum(cantidad_gramos)filter (where id_tipo_movimiento = 8) as entrada_empaquetado
from produccion.movimiento_inventario
where id_tipo_movimiento IN (8, 9)
group by id_tanda, id_lote
having sum(cantidad_gramos)
           filter (where id_tipo_movimiento = 9) is distinct from sum(cantidad_gramos) filter (where id_tipo_movimiento = 8)
order by id_tanda, id_lote ;


--22 verificar el catalogo de productos
select
    a.id_articulo,
    a.codigo_articulo,
    a.nombre,
    cp.nombre as categoria,
    p.porcentaje_cacao,
    p.sin_azucar,
    p.vida_util_meses,
    p.activo_comercial
from produccion.producto p
join produccion.articulo a
    on p.id_articulo = a.id_articulo
join produccion.categoria_producto cp
    on p.id_categoria_producto = cp.id_categoria_producto
order by a.id_articulo;


--23 verificar la clasificacion de los articulos
select
    a.nombre,
    case
        when p.id_articulo is not null and i.id_articulo is not null then 'Producto e ingrediente'
        when p.id_articulo is not null then 'Producto'
        when i.id_articulo is not null then 'Ingrediente'
        else 'Sin clasificar'
    end as clasificacion
from produccion.articulo a
left join produccion.producto p
    on a.id_articulo = p.id_articulo
left join produccion.ingrediente i
    on a.id_articulo = i.id_articulo
order by a.nombre ;

--24 verificar todas las presentaciones
select
    p.id_presentacion,
    p.codigo_presentacion,
    a.nombre as producto,
    p.nombre as presentacion,
    p.peso_gramos,
    p.activa
from produccion.presentacion p
join produccion.articulo a
    on p.id_producto = a.id_articulo
order by a.nombre, p.peso_gramos;


--25 verificar los identificadores de receta
select
    r.id_receta,
    a.nombre AS producto,
    r.version,
    r.activa
from produccion.receta r
join produccion.articulo a
    on r.id_producto = a.id_articulo
order by r.id_receta;


--26 verificar el peso total de las recetas
select
    r.id_receta,
    a.nombre as producto,
    count(dr.id_ingrediente) as cantidad_ingredientes,
    sum(dr.cantidad_gramos) as peso_total_gramos
from produccion.receta r
join produccion.articulo a
    on r.id_producto = a.id_articulo
join produccion.detalle_receta dr
    on r.id_receta = dr.id_receta
group by
    r.id_receta,
    a.nombre
order by r.id_receta;


--27 control de maquila
select
    mq.codigo_maquila,
    mq.empresa_maquiladora,
    mq.fecha_envio,
    mq.fecha_recepcion,
    mq.fecha_recepcion - mq.fecha_envio as duracion_dias,
    mq.costo_servicio,
    coalesce(sum(m.cantidad_gramos) filter (where m.id_tipo_movimiento = 11), 0) as cantidad_enviada,
    coalesce(sum(m.cantidad_gramos) filter (where m.id_tipo_movimiento = 12), 0) as cantidad_recibida,
    case
        when mq.fecha_recepcion is null then 'Pendiente'
        else 'Recibida'
    end as estado
from produccion.maquila mq
left join produccion.movimiento_inventario m
    on mq.id_maquila = m.id_maquila
group by
    mq.id_maquila,
    mq.codigo_maquila,
    mq.empresa_maquiladora,
    mq.fecha_envio,
    mq.fecha_recepcion,
    mq.costo_servicio
order by mq.codigo_maquila ;


--28 identificar productos que todavia no tienen una receta
select
    a.codigo_articulo,
    a.nombre as producto
from produccion.producto p
join produccion.articulo a
    ON p.id_articulo = a.id_articulo
left join produccion.receta r
    on p.id_articulo = r.id_producto
    and r.activa = true
where r.id_receta is null
    and a.activo = true
order by a.nombre;

--consultas simples
--1 consultar maquinas activas
select
    codigo_maquina,
    nombre,
    capacidad_gramos / 1000 as capacidad_kg
from produccion.maquina
where activa = true
order by capacidad_gramos desc;

--2 consultar ordenes de produccion aun no finalizadas
select
    codigo_orden,
    fecha_programada,
    cantidad_objetivo_gramos,
    estado
from produccion.orden_produccion
where estado in ('Pendiente', 'En produccion')
order by fecha_programada;

--3 consultar recetas activas
select
    id_receta,
    id_producto,
    version,
    fecha_de_creacion
from produccion.receta
where activa = true
order by fecha_de_creacion desc, id_receta;

