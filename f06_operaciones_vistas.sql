-- KAKAU | Vistas y demostraciones de operación
-- Fecha de corte académica: 11/01/2027, coherente con las consultas finales.
-- En un sistema real, la vista de inventario utilizaría CURRENT_DATE.
-- Las dos vistas permanecen creadas. Las tres operaciones se revierten con ROLLBACK.
-- La clasificación B2B/B2C se infiere de los pesos del catálogo académico.

select current_database();

create or replace view produccion.v_inventario_produccion as
select
    a.nombre as articulo,
    l.codigo_lote,
    l.fecha_vencimiento,
    sum(m.cantidad_gramos * tm.factor) as stock_gramos
from produccion.movimiento_inventario m
join produccion.tipo_movimiento tm
    on m.id_tipo_movimiento = tm.id_tipo_movimiento
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.articulo a
    on l.id_articulo = a.id_articulo
where m.fecha_movimiento::date <= DATE '2027-01-11'
group by
    l.id_lote,
    a.nombre,
    l.codigo_lote,
    l.fecha_vencimiento
having sum(m.cantidad_gramos * tm.factor) > 0;

select*
from produccion.v_inventario_produccion
order by articulo, fecha_vencimiento;


create or replace view produccion.v_catalogo_comercial as
select
    p.codigo_presentacion,
    a.nombre as producto,
    cp.nombre as categoria,
    pr.porcentaje_cacao,
    pr.sin_azucar,
    p.nombre as presentacion,
    p.peso_gramos,
    case
        when p.peso_gramos in (500, 1000) then 'B2B'
        when p.peso_gramos in (80, 120, 200) then 'B2C'
        else 'Sin clasificar'
    end as catalogo
from produccion.presentacion p
join produccion.producto pr
    on p.id_producto = pr.id_articulo
join produccion.articulo a
    on pr.id_articulo = a.id_articulo
join produccion.categoria_producto cp
    on pr.id_categoria_producto = cp.id_categoria_producto
where p.activa = true
    and a.activo = true
    and pr.activo_comercial = true;

--visualizacion ambos catalogos
select*
from produccion.v_catalogo_comercial
order by catalogo, producto, peso_gramos;

--visualizacion B2B
select*
from produccion.v_catalogo_comercial
where catalogo = 'B2B';

--visualizacionB2C
select*
from produccion.v_catalogo_comercial
where catalogo = 'B2C';



-- operacion 1: Ingreso de materia prima
begin;

-- Instrucciones y verificaciones
select*
from produccion.lote_articulo
where codigo_lote = 'LOTE-PRUEBA';

insert into produccion.lote_articulo (
    id_articulo,
    codigo_lote,
    fecha_ingreso,
    fecha_vencimiento,
    costo_unitario_gramo
)
values (
    1,
    'LOTE-PRUEBA',
    DATE '2027-01-11',
    DATE '2027-01-11' + 180,
    0.07
);

insert into produccion.movimiento_inventario (
    id_lote,
    id_tipo_movimiento,
    fecha_movimiento,
    cantidad_gramos
)
values (
    (select id_lote
     from produccion.lote_articulo
     where codigo_lote = 'LOTE-PRUEBA'),
    1,
    TIMESTAMP '2027-01-11 11:00:00',
    5000
);

select*
from produccion.v_inventario_produccion
where codigo_lote = 'LOTE-PRUEBA';

rollback;


-- Operación 2: Planificación de producción
begin;

-- Instrucciones y verificaciones
select*
from produccion.orden_produccion
where codigo_orden = 'OP-PRUEBA';

insert into produccion.orden_produccion (
    id_receta,
    codigo_orden,
    fecha_creacion,
    fecha_programada,
    cantidad_objetivo_gramos
)
values
    (1, 'OP-PRUEBA', DATE '2027-01-11', DATE '2027-01-11', 8000);

insert into produccion.tanda (
    id_orden,
    codigo_tanda,
    cantidad_planificada_gramos
)
values
    (
        (select id_orden
         from produccion.orden_produccion
         where codigo_orden = 'OP-PRUEBA'),
        'T-PRUEBA-01',
        4000
    ),
    (
        (select id_orden
         from produccion.orden_produccion
         where codigo_orden = 'OP-PRUEBA'),
        'T-PRUEBA-02',
        4000
    );

select
    op.codigo_orden,
    op.cantidad_objetivo_gramos,
    COUNT(t.id_tanda) AS cantidad_tandas,
    SUM(t.cantidad_planificada_gramos) AS total_planificado,
    op.estado
from produccion.orden_produccion op
join produccion.tanda t
    on op.id_orden = t.id_orden
where op.codigo_orden = 'OP-PRUEBA'
group by
    op.id_orden,
    op.codigo_orden,
    op.cantidad_objetivo_gramos,
    op.estado;

rollback;


-- Operación 3: Consumo de ingredientes
begin;
-- Instrucciones y verificaciones
select*
from produccion.v_inventario_produccion
where codigo_lote in ('LOTE-002', 'LOTE-003');

insert into produccion.orden_produccion (
    id_receta,
    codigo_orden,
    fecha_creacion,
    fecha_programada,
    cantidad_objetivo_gramos,
    estado
)
values
    (1, 'OP-CONSUMO-PRUEBA', DATE '2027-01-11', DATE '2027-01-11', 4000, 'En produccion');

insert into produccion.tanda (
    id_orden,
    codigo_tanda,
    cantidad_planificada_gramos,
    fecha_inicio,
    estado
)
values (
    (select id_orden
     from produccion.orden_produccion
     where codigo_orden = 'OP-CONSUMO-PRUEBA'),
    'T-CONSUMO-PRUEBA',
    4000,
    TIMESTAMP '2027-01-11 11:00:00',
    'En produccion'
);

insert into produccion.movimiento_inventario (
    id_lote,
    id_tipo_movimiento,
    id_tanda,
    fecha_movimiento,
    cantidad_gramos
)
values
    (
        2, 2,
        (select id_tanda
         from produccion.tanda
         where codigo_tanda = 'T-CONSUMO-PRUEBA'),
        TIMESTAMP '2027-01-11 11:00:00',
        2800
    ),
    (
        3, 2,
        (select id_tanda
         from produccion.tanda
         where codigo_tanda = 'T-CONSUMO-PRUEBA'),
        TIMESTAMP '2027-01-11 11:00:00',
        1200
    );

insert into produccion.consumo_tanda (
    id_movimiento,
    id_ingrediente_previsto,
    costo_unitario_aplicado
)
select 
    m.id_movimiento,
    l.id_articulo,
    l.costo_unitario_gramo
from  produccion.movimiento_inventario m
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.tanda t
    on m.id_tanda = t.id_tanda
where t.codigo_tanda = 'T-CONSUMO-PRUEBA'
    and m.id_tipo_movimiento = 2;

select 
    a.nombre as ingrediente,
    m.cantidad_gramos,
    ct.costo_unitario_aplicado,
    ROUND(m.cantidad_gramos * ct.costo_unitario_aplicado, 2) as costo_total
from  produccion.consumo_tanda ct
join produccion.movimiento_inventario m
    on ct.id_movimiento = m.id_movimiento
join produccion.lote_articulo l
    on m.id_lote = l.id_lote
join produccion.articulo a
    on l.id_articulo = a.id_articulo
join produccion.tanda t
    on m.id_tanda = t.id_tanda
where t.codigo_tanda = 'T-CONSUMO-PRUEBA'
order by costo_total desc;

select*
from produccion.v_inventario_produccion
where codigo_lote in ('LOTE-002', 'LOTE-003');

rollback;

SELECT 'articulo' AS tabla, COUNT(*) AS registros
FROM produccion.articulo
UNION ALL
SELECT 'producto', COUNT(*) FROM produccion.producto
UNION ALL
SELECT 'ingrediente', COUNT(*) FROM produccion.ingrediente
UNION ALL
SELECT 'receta', COUNT(*) FROM produccion.receta
UNION ALL
SELECT 'detalle_receta', COUNT(*) FROM produccion.detalle_receta
UNION ALL
SELECT 'presentacion', COUNT(*) FROM produccion.presentacion
UNION ALL
SELECT 'lote_articulo', COUNT(*) FROM produccion.lote_articulo
UNION ALL
SELECT 'orden_produccion', COUNT(*) FROM produccion.orden_produccion
UNION ALL
SELECT 'tanda', COUNT(*) FROM produccion.tanda
UNION ALL
SELECT 'movimiento_inventario', COUNT(*) FROM produccion.movimiento_inventario
UNION ALL
SELECT 'consumo_tanda', COUNT(*) FROM produccion.consumo_tanda
UNION ALL
SELECT 'ejecucion_proceso', COUNT(*) FROM produccion.ejecucion_proceso
UNION ALL
SELECT 'costo_adicional_tanda', COUNT(*) FROM produccion.costo_adicional_tanda
UNION ALL
SELECT 'maquila', COUNT(*) FROM produccion.maquila
ORDER BY registros DESC;