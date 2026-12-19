select current_database();

-- Prueba de integridad 1: cantidad negativa
insert into produccion.movimiento_inventario (
    id_lote,
    id_tipo_movimiento,
    cantidad_gramos
)
values
    (1, 2, -500);

-- Prueba de integridad 2: lote inexistente
insert into produccion.movimiento_inventario (
    id_lote,
    id_tipo_movimiento,
    cantidad_gramos
)
values
    (9999, 1, 500);

-- Prueba de integridad 3: código de artículo duplicado
insert into produccion.articulo (
    codigo_articulo,
    nombre,
    id_unidad_medida
)
values
    ('ART-001', 'Articulo de prueba', 1);

-- Prueba de integridad 4: campo obligatorio sin valor
insert into produccion.proceso (nombre)
values (null);

-- Prueba de integridad 5: ingrediente duplicado en una receta
insert into produccion.detalle_receta (
    id_receta,
    id_ingrediente,
    cantidad_gramos
)
values
    (1, 1, 500);