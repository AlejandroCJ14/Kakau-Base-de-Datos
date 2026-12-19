-- KAKAU | Crear el esquema en una base vacía.
-- ON DELETE NO ACTION explicita la política que PostgreSQL aplica por defecto.
BEGIN;

select  current_database();

create schema produccion;

create table produccion.unidad_medida (
    id_unidad_medida integer generated always as identity primary key,
    nombre varchar(50) not null unique,
    abreviatura varchar(10) not null unique 
);

create table produccion.categoria_producto (
	id_categoria_producto integer generated always as identity primary key,
	nombre varchar(100) not null unique 
);

create table produccion.articulo(
	id_articulo integer generated always as identity primary key,
	codigo_articulo varchar(20) not null unique,
	nombre varchar(100) not null,
	descripcion varchar(300),
	activo boolean not null default true,
	id_unidad_medida integer not null,
	
	foreign key (id_unidad_medida)
	references produccion.unidad_medida (id_unidad_medida) ON DELETE NO ACTION
);

create table produccion.producto(
	id_articulo integer primary key,
	id_categoria_producto integer not null,
	porcentaje_cacao numeric(5,2),
	sin_azucar boolean,
	vida_util_meses integer,
	activo_comercial boolean not null default true,
	
	foreign key (id_articulo)
	references produccion.articulo (id_articulo) ON DELETE NO ACTION,
	
	foreign key (id_categoria_producto)
	references produccion.categoria_producto (id_categoria_producto) ON DELETE NO ACTION,
	
	check (porcentaje_cacao between 0 and 100),
	check (vida_util_meses > 0)
);


create table produccion.ingrediente(
	id_articulo integer primary key,
	
	foreign key (id_articulo)
	references produccion.articulo (id_articulo) ON DELETE NO ACTION
);

create table produccion.receta(
	id_receta integer generated always as identity primary key,
	id_producto integer not null,
	version integer not null check (version > 0),
	fecha_de_creacion date not null default current_date,
	activa boolean not null default true,
	observaciones varchar(500),
	
	foreign key (id_producto)
	references produccion.producto (id_articulo) ON DELETE NO ACTION,
	
	unique (id_producto, version)
);

create table produccion.detalle_receta (
	id_receta integer not null,
	id_ingrediente integer not null,
	cantidad_gramos numeric(10,3) not null,
	
	primary key (id_receta, id_ingrediente),
	
	foreign key (id_receta)
	references produccion.receta (id_receta) ON DELETE NO ACTION,
	
	foreign key (id_ingrediente)
	references produccion.ingrediente (id_articulo) ON DELETE NO ACTION,
	
	check (cantidad_gramos > 0)
);

create table produccion.presentacion (
	id_presentacion integer generated always as identity primary key,
	id_producto integer not null,
	codigo_presentacion varchar(20) not null unique,
	nombre varchar(100) not null,
	peso_gramos numeric(10,3) not null,
	activa boolean not null default true,
	
	foreign key (id_producto)
	references produccion.producto (id_articulo) ON DELETE NO ACTION,
	
	check (peso_gramos > 0)
);

create table produccion.lote_articulo (
	id_lote integer generated always as identity primary key,
	id_articulo integer not null,
	codigo_lote varchar(30) not null unique,
	fecha_ingreso date not null default current_date,
	fecha_elaboracion date,
	fecha_vencimiento date,
	costo_unitario_gramo numeric(14,6),
	observaciones varchar(500),
	
foreign key (id_articulo)
references produccion.articulo(id_articulo) ON DELETE NO ACTION,

check (costo_unitario_gramo >= 0),
check (fecha_vencimiento > fecha_elaboracion) 
);

create table produccion.tipo_movimiento(
	id_tipo_movimiento integer generated always as identity primary key,
	nombre varchar(60) not null unique,
	factor integer not null,
	
	check (factor in (-1,1))
);

create table produccion.orden_produccion (
	id_orden integer generated always as identity primary key,
	id_receta integer not null,
	codigo_orden varchar(20) not null unique,
	fecha_creacion date not null default current_date,
	fecha_programada date not null,
	cantidad_objetivo_gramos numeric(12,3) not null,
	estado varchar(20) not null default 'Pendiente',
	observaciones varchar(500),
	
	foreign key (id_receta)
	references produccion.receta (id_receta) ON DELETE NO ACTION,
	
	check (cantidad_objetivo_gramos > 0),
	check (estado in (
		'Pendiente',
		'En produccion',
		'Completada',
		'Cancelada'
		))
	);
	
create table produccion.tanda (
	id_tanda integer generated always as identity primary key,
	id_orden integer not null,
	id_lote integer,
	codigo_tanda varchar(20) not null unique,
	cantidad_planificada_gramos numeric(12,3) not null,
	fecha_inicio timestamp,
	fecha_fin timestamp,
	estado varchar(20) not null default 'Pendiente',
	observaciones varchar(500),
		
	foreign key (id_orden)
	references produccion.orden_produccion(id_orden) ON DELETE NO ACTION,
		
	foreign key (id_lote)
	references produccion.lote_articulo (id_lote) ON DELETE NO ACTION,
		
	check (cantidad_planificada_gramos > 0),
		
	check (estado in (
		'Pendiente',
		'En produccion',
		'Completada',
		'Cancelada'
	)),
		
	check(
		fecha_fin is null or 
		(fecha_inicio is not null and fecha_fin >= fecha_inicio)
	)
);

create table produccion.maquila (
	id_maquila integer generated always as identity primary key,
	codigo_maquila varchar(20) not null unique,
	empresa_maquiladora varchar(150) not null,
	fecha_envio date not null,
	fecha_recepcion date,
	costo_servicio numeric(12,2),
	observaciones varchar(500),
	
	check (fecha_recepcion >= fecha_envio),
	check (costo_servicio >= 0)
);

create table produccion.movimiento_inventario (
    id_movimiento integer generated always as identity primary key,
    id_lote integer not null ,
    id_tipo_movimiento integer not null,
    id_presentacion integer,
    id_tanda integer,
    id_maquila integer,
    fecha_movimiento timestamp not null default current_timestamp,
    cantidad_gramos numeric(12,3) not null,
    costo_empaque_aplicado numeric(12,4),
    observaciones varchar(500),

    foreign key (id_lote)
    references produccion.lote_articulo(id_lote) ON DELETE NO ACTION,

    foreign key (id_tipo_movimiento)
    references produccion.tipo_movimiento(id_tipo_movimiento) ON DELETE NO ACTION,

    foreign key (id_presentacion)
    references produccion.presentacion(id_presentacion) ON DELETE NO ACTION,

    foreign key (id_tanda)
    references produccion.tanda(id_tanda) ON DELETE NO ACTION,

    foreign key (id_maquila)
    references produccion.maquila(id_maquila) ON DELETE NO ACTION,

    check (cantidad_gramos > 0),

    check (costo_empaque_aplicado >= 0),

    check (id_tanda is null or id_maquila is null)
);
	
create table produccion.consumo_tanda (
    id_movimiento integer primary key,
    id_ingrediente_previsto integer,
    costo_unitario_aplicado numeric(14,6),

    foreign key (id_movimiento)
    references produccion.movimiento_inventario(id_movimiento) ON DELETE NO ACTION,

    foreign key (id_ingrediente_previsto)
    references produccion.ingrediente(id_articulo) ON DELETE NO ACTION,

    check (costo_unitario_aplicado >= 0)
);

create table produccion.maquina (
	id_maquina integer generated always as identity primary key,
	codigo_maquina varchar(20) not null unique,
	nombre varchar(100) not null,
	capacidad_gramos numeric(12,3),
	fecha_adquisicion date,
	activa boolean not null default true
	check (capacidad_gramos > 0)
);

create table produccion.proceso (
    id_proceso integer generated always as identity primary key,
    nombre varchar(100) not null unique,
    descripcion varchar(300)
);

create table produccion.persona (
	id_persona integer generated always as identity primary key,
	nombre varchar(80) not null,
	apellido varchar(80) not null,
	activa boolean not null default true
	);

create table produccion.receta_proceso (
	id_receta_proceso integer generated always as identity primary key,
	id_receta integer not null,
	id_proceso integer not null,
	orden integer not null,
	tiempo_estimado_minutos numeric(10,2),
	
	foreign key (id_receta)
	references produccion.receta (id_receta) ON DELETE NO ACTION,
	
	foreign key (id_proceso)
	references produccion.proceso(id_proceso) ON DELETE NO ACTION,
	
	unique(id_receta,orden),
	
	check(orden > 0),
	check(tiempo_estimado_minutos > 0)
);

create table produccion.ejecucion_proceso (
    id_ejecucion integer generated always as identity primary key,
    id_tanda integer not null,
    id_proceso integer not null,
    id_maquina integer,
    id_presentacion integer,
    fecha_inicio timestamp not null,
    fecha_fin timestamp,
    observaciones varchar(500),

    foreign key (id_tanda)
    references produccion.tanda(id_tanda) ON DELETE NO ACTION,

    foreign key (id_proceso)
    references produccion.proceso(id_proceso) ON DELETE NO ACTION,

    foreign key (id_maquina)
    references produccion.maquina(id_maquina) ON DELETE NO ACTION,

    foreign key (id_presentacion)
    references produccion.presentacion(id_presentacion) ON DELETE NO ACTION,

    check (fecha_fin >= fecha_inicio)
);

create table produccion.participacion_proceso (
	id_ejecucion integer not null,
	id_persona integer not null,
	
	primary key (id_ejecucion, id_persona),
	
	foreign key (id_ejecucion)
	references produccion.ejecucion_proceso(id_ejecucion) ON DELETE NO ACTION,
	
	foreign key (id_persona)
	references produccion.persona (id_persona) ON DELETE NO ACTION
);

create table  produccion.costo_adicional_tanda (
    id_costo integer generated always as identity primary key,
    id_tanda integer not null,
    concepto varchar(100) not null,
    importe numeric(12,2) not null,
    es_estimado boolean not null, -- no conocen con exactitud algunos costos
    observaciones varchar(300),

    foreign key (id_tanda)
    references produccion.tanda(id_tanda) ON DELETE NO ACTION,

    check (importe >= 0)
);

create table produccion.costo_empaque (
    id_costo_empaque integer generated always as identity primary key,
    id_presentacion integer not null,
    costo_unitario numeric(12,4) not null,
    fecha_vigencia date not null,

    foreign key (id_presentacion)
    references produccion.presentacion(id_presentacion) ON DELETE NO ACTION,

    unique (id_presentacion, fecha_vigencia),

    check (costo_unitario >= 0)
);

create table produccion.precio_referencia (
    id_precio integer generated always as identity primary key,
    id_presentacion integer not null,
    precio numeric(12,2) not null,
    fecha_vigencia date not null,
    observaciones varchar(300),

    foreign key (id_presentacion)
    references produccion.presentacion(id_presentacion) ON DELETE NO ACTION,

    unique (id_presentacion, fecha_vigencia),

    check (precio > 0)
);

select count(*) as cantidad_tablas
from information_schema.tables
where table_schema = 'produccion'
    and table_type = 'BASE TABLE';

COMMIT;
