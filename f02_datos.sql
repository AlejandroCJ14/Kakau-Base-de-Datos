
BEGIN;

-- ==============================================================
-- A. CARGA ORIGINAL
-- ==============================================================

-- 1. Catálogos
INSERT INTO produccion.unidad_medida (nombre, abreviatura)
VALUES ('Gramo', 'g'), ('Kilogramo', 'kg'), ('Unidad', 'un');

INSERT INTO produccion.categoria_producto (nombre)
VALUES ('Chocolate'), ('Derivados del cacao'), ('Nibs de cacao');

-- ID nuevos: 1–5 conservados; 6–14 equivalen a 7–15 del original.
INSERT INTO produccion.articulo (codigo_articulo, nombre, id_unidad_medida)
VALUES
    ('ART-001', 'Nibs de cacao', 1),
    ('ART-002', 'Azúcar', 1),
    ('ART-003', 'Manteca de cacao', 1),
    ('ART-004', 'Submarino 100%', 1),
    ('ART-005', 'Chocolate 70%', 1),
    ('ART-006', 'Leche en polvo', 1),
    ('ART-007', 'Alulosa', 1),
    ('ART-008', 'Chocolate blanco', 1),
    ('ART-009', 'Chocolate con leche 40%', 1),
    ('ART-010', 'Chocolate con leche 55%', 1),
    ('ART-011', 'Chocolate con leche 40% sin azucar', 1),
    ('ART-012', 'Chocolate con leche 56% sin azucar', 1),
    ('ART-013', 'Chocolate 70% sin azucar', 1),
    ('ART-014', 'Cocoa en polvo', 1);

INSERT INTO produccion.producto
    (id_articulo, id_categoria_producto, porcentaje_cacao, sin_azucar, vida_util_meses)
VALUES
    (1, 3, NULL, NULL, NULL),
    (3, 2, NULL, NULL, NULL),
    (4, 1, 100, TRUE, 24),
    (5, 1, 70, FALSE, 12),
    (8, 1, NULL, NULL, NULL),
    (9, 1, 40, FALSE, NULL),
    (10, 1, 55, FALSE, NULL),
    (11, 1, 40, TRUE, NULL),
    (12, 1, 56, TRUE, NULL),
    (13, 1, 70, TRUE, NULL),
    (14, 2, 100, TRUE, NULL);

INSERT INTO produccion.ingrediente (id_articulo)
VALUES (1), (2), (3), (4), (5), (6), (7);

-- 2. Recetas y presentaciones
INSERT INTO produccion.receta (id_producto, version, fecha_de_creacion, observaciones)
VALUES
    (5, 1, '2026-12-17', 'Receta ficticia para pruebas academicas'),
    (4, 1, '2026-12-18', 'Receta ficticia para pruebas academicas'),
    (9, 1, '2026-12-18', 'Receta ficticia para pruebas academicas'),
    (10, 1, '2026-12-18', 'Receta ficticia para pruebas academicas'),
    (11, 1, '2026-12-18', 'Receta ficticia para pruebas academicas'),
    (12, 1, '2026-12-18', 'Receta ficticia para pruebas academicas'),
    (13, 1, '2026-12-18', 'Receta ficticia para pruebas academicas');

INSERT INTO produccion.detalle_receta (id_receta, id_ingrediente, cantidad_gramos)
VALUES
    (1, 1, 2800), (1, 2, 1200),
    (2, 1, 4000),
    (3, 1, 1200), (3, 3, 400), (3, 6, 1000), (3, 2, 1400),
    (4, 1, 1800), (4, 3, 400), (4, 6, 800), (4, 2, 1000),
    (5, 1, 1200), (5, 3, 400), (5, 6, 1000), (5, 7, 1400),
    (6, 1, 1840), (6, 3, 400), (6, 6, 760), (6, 7, 1000),
    (7, 1, 2800), (7, 7, 1200);

INSERT INTO produccion.presentacion (id_producto, codigo_presentacion, nombre, peso_gramos)
VALUES
    (5, 'PRE-001', 'Barra', 80),
    (5, 'PRE-002', 'Bolsa', 500),
    (5, 'PRE-003', 'Bolsa', 1000),
    (1, 'PRE-004', 'Bolsa', 200),
    (4, 'PRE-005', 'Paquete de 6 unidades', 120),
    (11, 'PRE-006', 'Barra', 80),
    (12, 'PRE-007', 'Barra', 80),
    (13, 'PRE-008', 'Barra', 80),
    (8, 'PRE-009', 'Bolsa', 500),
    (8, 'PRE-010', 'Bolsa', 1000),
    (9, 'PRE-011', 'Bolsa', 500),
    (9, 'PRE-012', 'Bolsa', 1000),
    (10, 'PRE-013', 'Bolsa', 500),
    (10, 'PRE-014', 'Bolsa', 1000),
    (13, 'PRE-015', 'Bolsa', 500),
    (13, 'PRE-016', 'Bolsa', 1000);

-- 3. Lotes
-- ID nuevos 11,12,13 corresponden a 12,13,14 del original.
INSERT INTO produccion.lote_articulo
    (id_articulo, codigo_lote, fecha_ingreso, fecha_elaboracion, fecha_vencimiento, costo_unitario_gramo)
VALUES
    (1, 'LOTE-001', '2026-12-17', NULL, '2027-06-01', 0.060000),
    (1, 'LOTE-002', '2026-12-17', NULL, '2027-10-01', 0.080000),
    (2, 'LOTE-003', '2026-12-17', NULL, '2028-01-01', 0.010000),
    (5, 'LOTE-004', '2026-12-19', '2026-12-19', '2027-12-19', 0.061538),
    (5, 'SOB-001', '2026-12-19', '2026-12-19', '2027-12-19', 0.061538),
    (5, 'LOTE-005', '2026-12-19', '2026-12-19', '2027-12-19', 0.061154),
    (3, 'LOTE-006', '2026-12-18', NULL, '2027-12-01', 0.100000),
    (6, 'LOTE-007', '2026-12-18', NULL, '2027-06-01', 0.040000),
    (7, 'LOTE-008', '2026-12-18', NULL, '2027-10-01', 0.120000),
    (4, 'LOTE-009', '2026-12-18', NULL, '2027-12-18', 0.070000),
    (5, 'LOTE-010', '2026-12-20', '2026-12-20', '2027-06-01', 0.062077),
    (3, 'LOTE-011', '2027-01-10', NULL, '2027-06-01', 0.105263),
    (14, 'LOTE-012', '2027-01-10', NULL, '2027-06-01', 0.105263);

INSERT INTO produccion.tipo_movimiento (nombre, factor)
VALUES
    ('Entrada de materia prima', 1),
    ('Consumo en produccion', -1),
    ('Produccion terminada', 1),
    ('Ajuste positivo', 1),
    ('Ajuste negativo', -1),
    ('Descarte de inventario', -1),
    ('Salida de producto terminado', -1),
    ('Entrada por empaquetado', 1),
    ('Salida para empaquetado', -1),
    ('Entrada de sobrante recuperable', 1),
    ('Envio a maquila', -1),
    ('Recepcion de maquila', 1);

-- 4. Órdenes y tandas en su estado final
INSERT INTO produccion.orden_produccion
    (id_receta, codigo_orden, fecha_creacion, fecha_programada, cantidad_objetivo_gramos, estado)
VALUES
    (1, 'OP-001', '2026-12-17', '2026-12-17', 8000, 'En produccion'),
    (1, 'OP-002', '2026-12-18', '2026-12-19', 4000, 'Completada');

INSERT INTO produccion.tanda
    (id_orden, id_lote, codigo_tanda, cantidad_planificada_gramos, fecha_inicio, fecha_fin, estado)
VALUES
    (1, 4, 'T-001', 4000, '2026-12-18 08:00:00', '2026-12-19 09:50:00', 'Completada'),
    (1, 6, 'T-002', 4000, '2026-12-18 10:00:00', '2026-12-19 09:30:00', 'Completada'),
    (2, 11, 'T-003', 4000, '2026-12-19 10:00:00', '2026-12-20 10:10:00', 'Completada');

INSERT INTO produccion.maquila
    (codigo_maquila, empresa_maquiladora, fecha_envio, fecha_recepcion, costo_servicio, observaciones)
VALUES
    ('MAQ-001', 'Empresa de prueba', '2026-12-20', '2027-01-10', 80.00, 'Simulacion academica de maquila');

-- 5. Inventario: 30 movimientos válidos
-- El orden de las filas conserva la secuencia de operaciones del proyecto.
-- ID de movimientos de consumo en esta base: 4,5,11,12,21,22,23,24.
INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_presentacion, id_tanda, id_maquila, fecha_movimiento, cantidad_gramos, costo_empaque_aplicado, observaciones)
VALUES
    -- Entradas iniciales
    (1, 1, NULL, NULL, NULL, '2026-12-17 09:00:00', 10000, NULL, NULL),
    (2, 1, NULL, NULL, NULL, '2026-12-17 09:00:00', 10000, NULL, NULL),
    (3, 1, NULL, NULL, NULL, '2026-12-17 09:00:00', 6000, NULL, NULL),
    -- T-001
    (1, 2, NULL, 1, NULL, '2026-12-18 08:00:00', 2800, NULL, NULL),
    (3, 2, NULL, 1, NULL, '2026-12-18 08:00:00', 1200, NULL, NULL),
    (4, 3, NULL, 1, NULL, '2026-12-19 09:10:00', 3700, NULL, NULL),
    (5, 10, NULL, 1, NULL, '2026-12-19 09:10:00', 200, NULL, NULL),
    (4, 9, NULL, 1, NULL, '2026-12-19 09:10:00', 3700, NULL, NULL),
    (4, 8, 1, 1, NULL, '2026-12-19 09:40:00', 3200, 2.00, NULL),
    (4, 8, 2, 1, NULL, '2026-12-19 09:50:00', 500, 3.50, NULL),
    -- T-002
    (1, 2, NULL, 2, NULL, '2026-12-18 10:00:00', 2800, NULL, NULL),
    (3, 2, NULL, 2, NULL, '2026-12-18 10:00:00', 1200, NULL, NULL),
    (6, 3, NULL, 2, NULL, '2026-12-19 08:50:00', 3900, NULL, NULL),
    (6, 9, NULL, 2, NULL, '2026-12-19 08:50:00', 3900, NULL, NULL),
    (6, 8, 1, 2, NULL, '2026-12-19 09:15:00', 2400, 2.00, NULL),
    (6, 8, 2, 2, NULL, '2026-12-19 09:30:00', 1500, 3.50, NULL),
    -- Otras entradas
    (7, 1, NULL, NULL, NULL, '2026-12-18 09:00:00', 2000, NULL, NULL),
    (8, 1, NULL, NULL, NULL, '2026-12-18 09:00:00', 3000, NULL, NULL),
    (9, 1, NULL, NULL, NULL, '2026-12-18 09:00:00', 2400, NULL, NULL),
    (10, 4, NULL, NULL, NULL, '2026-12-18 14:14:22.228', 1000, NULL, 'Saldo inicial ficticio'),
    -- T-003: sustitución y reaprovechamiento
    (1, 2, NULL, 3, NULL, '2026-12-19 10:00:00', 2160, NULL, NULL),
    (3, 2, NULL, 3, NULL, '2026-12-19 10:00:00', 1140, NULL, NULL),
    (10, 2, NULL, 3, NULL, '2026-12-19 10:00:00', 500, NULL, 'Sustitucion de nibs por submarinos'),
    (5, 2, NULL, 3, NULL, '2026-12-19 10:00:00', 200, NULL, 'Reutilizacion de sobrante de chocolate 70%'),
    (11, 3, NULL, 3, NULL, '2026-12-20 09:50:00', 4000, NULL, NULL),
    (11, 9, NULL, 3, NULL, '2026-12-20 09:50:00', 4000, NULL, NULL),
    (11, 8, 3, 3, NULL, '2026-12-20 10:10:00', 4000, 5.00, NULL),
    -- Maquila
    (1, 11, NULL, NULL, 1, '2026-12-20 11:00:00', 2000, NULL, NULL),
    (12, 12, NULL, NULL, 1, '2027-01-10 09:00:00', 800, NULL, NULL),
    (13, 12, NULL, NULL, 1, '2027-01-10 09:00:00', 1100, NULL, NULL);

INSERT INTO produccion.consumo_tanda
    (id_movimiento, id_ingrediente_previsto, costo_unitario_aplicado)
VALUES
    (4, 1, 0.06), (5, 2, 0.01),
    (11, 1, 0.06), (12, 2, 0.01),
    (21, 1, 0.06), (22, 2, 0.01),
    (23, 1, 0.07), (24, NULL, 0.061538);

-- 6. Equipos, procesos y personal
INSERT INTO produccion.maquina (codigo_maquina, nombre, capacidad_gramos)
VALUES ('M-001', 'Melanger 1', 5000), ('M-002', 'Melanger 2', 5000);

INSERT INTO produccion.proceso (nombre)
VALUES ('Tostado'), ('Descascarillado'), ('Refinado'), ('Templado'), ('Moldeado'), ('Empaquetado');

INSERT INTO produccion.persona (nombre, apellido)
VALUES ('Mateo', 'Fuchtner'), ('Jorge Adrian', 'Velasco'), ('Leonardo', 'Rios');

INSERT INTO produccion.receta_proceso (id_receta, id_proceso, orden, tiempo_estimado_minutos)
VALUES (1, 3, 1, 1440), (1, 4, 2, 30), (1, 5, 3, 20), (1, 6, 4, 40);

INSERT INTO produccion.ejecucion_proceso
    (id_tanda, id_proceso, id_maquina, id_presentacion, fecha_inicio, fecha_fin)
VALUES
    (1, 3, 1, NULL, '2026-12-18 08:00:00', '2026-12-19 08:00:00'),
    (1, 4, NULL, NULL, '2026-12-19 08:00:00', '2026-12-19 08:40:00'),
    (1, 5, NULL, NULL, '2026-12-19 08:40:00', '2026-12-19 09:10:00'),
    (1, 6, NULL, 1, '2026-12-19 09:10:00', '2026-12-19 09:40:00'),
    (1, 6, NULL, 2, '2026-12-19 09:40:00', '2026-12-19 09:50:00'),
    (2, 3, 2, NULL, '2026-12-18 10:00:00', '2026-12-19 08:00:00'),
    (2, 4, NULL, NULL, '2026-12-19 08:00:00', '2026-12-19 08:30:00'),
    (2, 5, NULL, NULL, '2026-12-19 08:30:00', '2026-12-19 08:50:00'),
    (2, 6, NULL, 1, '2026-12-19 08:50:00', '2026-12-19 09:15:00'),
    (2, 6, NULL, 2, '2026-12-19 09:15:00', '2026-12-19 09:30:00'),
    (3, 3, 1, NULL, '2026-12-19 10:00:00', '2026-12-20 09:00:00'),
    (3, 4, NULL, NULL, '2026-12-20 09:00:00', '2026-12-20 09:30:00'),
    (3, 5, NULL, NULL, '2026-12-20 09:30:00', '2026-12-20 09:50:00'),
    (3, 6, NULL, 3, '2026-12-20 09:50:00', '2026-12-20 10:10:00');

INSERT INTO produccion.participacion_proceso (id_ejecucion, id_persona)
VALUES (1, 1), (2, 2), (3, 2), (4, 1), (4, 2), (5, 2);

-- 7. Costos y precios de referencia
INSERT INTO produccion.costo_adicional_tanda (id_tanda, concepto, importe, es_estimado)
VALUES
    (1, 'Electricidad', 15, TRUE),
    (1, 'Mano de obra', 40, TRUE),
    (1, 'Limpieza', 5, TRUE),
    (2, 'Electricidad', 13.50, TRUE),
    (2, 'Mano de obra', 40, TRUE),
    (2, 'Limpieza', 5, TRUE),
    (3, 'Electricidad', 15, TRUE),
    (3, 'Mano de obra', 40, TRUE),
    (3, 'Limpieza', 5, TRUE);

INSERT INTO produccion.costo_empaque (id_presentacion, costo_unitario, fecha_vigencia)
VALUES (1, 2.00, '2026-12-18'), (2, 3.50, '2026-12-18'), (3, 5.00, '2026-12-18');

INSERT INTO produccion.precio_referencia (id_presentacion, precio, fecha_vigencia)
VALUES (1, 25.00, '2026-12-18'), (2, 110.00, '2026-12-18'), (3, 200.00, '2026-12-18');

-- ==============================================================
-- B. AMPLIACION: ORDENES, TANDAS E INSUMOS
-- ==============================================================

-- 13 órdenes adicionales: 4 iniciadas, 9 pendientes.
INSERT INTO produccion.orden_produccion
    (id_receta, codigo_orden, fecha_creacion, fecha_programada,
     cantidad_objetivo_gramos, estado, observaciones)
VALUES
    (1, 'OP-003', '2027-01-11', '2027-01-11', 4000, 'En produccion', 'Simulacion academica'),
    (1, 'OP-004', '2027-01-11', '2027-01-11', 4000, 'En produccion', 'Simulacion academica'),
    (1, 'OP-005', '2027-01-11', '2027-01-11', 4000, 'En produccion', 'Simulacion academica'),
    (1, 'OP-006', '2027-01-11', '2027-01-11', 4000, 'En produccion', 'Simulacion academica'),
    (1, 'OP-007', '2027-01-11', '2027-01-12', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-008', '2027-01-11', '2027-01-13', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-009', '2027-01-11', '2027-01-14', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-010', '2027-01-11', '2027-01-15', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-011', '2027-01-11', '2027-01-16', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-012', '2027-01-11', '2027-01-17', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-013', '2027-01-11', '2027-01-18', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-014', '2027-01-11', '2027-01-19', 4000, 'Pendiente', 'Simulacion academica'),
    (1, 'OP-015', '2027-01-11', '2027-01-20', 4000, 'Pendiente', 'Simulacion academica');

-- Una tanda planificada de 4 kg por orden.
INSERT INTO produccion.tanda
    (id_orden, codigo_tanda, cantidad_planificada_gramos,
     fecha_inicio, estado, observaciones)
VALUES
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-003'), 'T-004', 4000, '2027-01-11 09:00:00', 'En produccion', 'Simulacion: ingredientes preparados'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-004'), 'T-005', 4000, '2027-01-11 09:00:00', 'En produccion', 'Simulacion: ingredientes preparados'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-005'), 'T-006', 4000, '2027-01-11 09:00:00', 'En produccion', 'Simulacion: ingredientes preparados'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-006'), 'T-007', 4000, '2027-01-11 09:00:00', 'En produccion', 'Simulacion: ingredientes preparados'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-007'), 'T-008', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-008'), 'T-009', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-009'), 'T-010', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-010'), 'T-011', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-011'), 'T-012', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-012'), 'T-013', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-013'), 'T-014', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-014'), 'T-015', 4000, NULL, 'Pendiente', 'Simulacion: orden programada'),
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-015'), 'T-016', 4000, NULL, 'Pendiente', 'Simulacion: orden programada');

-- Dos lotes nuevos de ingredientes para cuatro tandas.
INSERT INTO produccion.lote_articulo
    (id_articulo, codigo_lote, fecha_ingreso, fecha_vencimiento,
     costo_unitario_gramo, observaciones)
VALUES
    (1, 'LOTE-SIM-013', '2027-01-11', '2027-12-01', 0.06, 'Datos simulados'),
    (2, 'LOTE-SIM-014', '2027-01-11', '2028-01-01', 0.01, 'Datos simulados');

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-013'), 1, '2027-01-11 08:00:00', 11200),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-014'), 1, '2027-01-11 08:00:00', 4800);

-- Ingredientes retirados de inventario para cuatro tandas.
INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-013'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-004'), '2027-01-11 09:00:00', 2800),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-014'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-004'), '2027-01-11 09:00:00', 1200),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-013'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-005'), '2027-01-11 09:00:00', 2800),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-014'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-005'), '2027-01-11 09:00:00', 1200),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-013'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-006'), '2027-01-11 09:00:00', 2800),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-014'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-006'), '2027-01-11 09:00:00', 1200),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-013'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-007'), '2027-01-11 09:00:00', 2800),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'LOTE-SIM-014'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-007'), '2027-01-11 09:00:00', 1200);

-- Guardar el costo histórico correspondiente a cada consumo.
INSERT INTO produccion.consumo_tanda
    (id_movimiento, id_ingrediente_previsto, costo_unitario_aplicado)
SELECT m.id_movimiento, l.id_articulo, l.costo_unitario_gramo
FROM produccion.movimiento_inventario m
JOIN produccion.lote_articulo l ON m.id_lote = l.id_lote
JOIN produccion.tanda t ON m.id_tanda = t.id_tanda
WHERE m.id_tipo_movimiento = 2
  AND l.codigo_lote IN ('LOTE-SIM-013', 'LOTE-SIM-014')
  AND t.codigo_tanda IN ('T-004', 'T-005', 'T-006', 'T-007');

-- Dos refinados en marcha, cada uno en una máquina;
-- las otras dos tandas iniciadas tienen los insumos separados.
INSERT INTO produccion.ejecucion_proceso
    (id_tanda, id_proceso, id_maquina, fecha_inicio, observaciones)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-004'), 3, 1, '2027-01-11 09:30:00', 'Simulacion: refinado en curso'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-005'), 3, 2, '2027-01-11 09:30:00', 'Simulacion: refinado en curso');

-- ==============================================================
-- C. DIVERSIFICACION DE ORDENES PENDIENTES
-- ==============================================================

UPDATE produccion.orden_produccion
SET id_receta = CASE codigo_orden
    WHEN 'OP-007' THEN 2
    WHEN 'OP-008' THEN 3
    WHEN 'OP-009' THEN 4
    WHEN 'OP-010' THEN 5
    WHEN 'OP-011' THEN 6
    WHEN 'OP-012' THEN 7
END
WHERE codigo_orden IN (
    'OP-007', 'OP-008', 'OP-009',
    'OP-010', 'OP-011', 'OP-012'
)
AND estado = 'Pendiente';

-- ==============================================================
-- D. TANDAS COMPLETADAS DE OTRAS VARIEDADES
-- ==============================================================

-- 1. Nuevas existencias de ingredientes

INSERT INTO produccion.lote_articulo
    (id_articulo, codigo_lote, fecha_ingreso, fecha_vencimiento, costo_unitario_gramo, observaciones)
VALUES
    (1, 'SIM-MP-001', '2027-01-03', '2027-12-01', 0.06, 'Simulacion academica'),
    (2, 'SIM-MP-002', '2027-01-03', '2027-12-01', 0.01, 'Simulacion academica'),
    (3, 'SIM-MP-003', '2027-01-03', '2027-12-01', 0.10, 'Simulacion academica'),
    (6, 'SIM-MP-004', '2027-01-03', '2027-12-01', 0.04, 'Simulacion academica'),
    (7, 'SIM-MP-005', '2027-01-03', '2027-12-01', 0.12, 'Simulacion academica');

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-001'), 1, '2027-01-03 08:00:00', 12000),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-002'), 1, '2027-01-03 08:00:00', 4000),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-003'), 1, '2027-01-03 08:00:00', 2000),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-004'), 1, '2027-01-03 08:00:00', 3000),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-005'), 1, '2027-01-03 08:00:00', 3000);

-- 2. Plan de procesos simulado para las tres recetas nuevas en producción

INSERT INTO produccion.receta_proceso
    (id_receta, id_proceso, orden, tiempo_estimado_minutos)
VALUES
    (2, 3, 1, 1440),
    (2, 4, 2, 30),
    (2, 5, 3, 20),
    (2, 6, 4, 40),
    (3, 3, 1, 1440),
    (3, 4, 2, 30),
    (3, 5, 3, 20),
    (3, 6, 4, 40),
    (7, 3, 1, 1440),
    (7, 4, 2, 30),
    (7, 5, 3, 20),
    (7, 6, 4, 40);

-- 3. Costos de empaque y precios de referencia simulados

INSERT INTO produccion.costo_empaque
    (id_presentacion, costo_unitario, fecha_vigencia)
VALUES
    (5, 2.50, '2027-01-03'),
    (11, 3.80, '2027-01-03'),
    (8, 2.20, '2027-01-03');

INSERT INTO produccion.precio_referencia
    (id_presentacion, precio, fecha_vigencia, observaciones)
VALUES
    (5, 32, '2027-01-03', 'Precio simulado'),
    (11, 125, '2027-01-03', 'Precio simulado'),
    (8, 30, '2027-01-03', 'Precio simulado');

-- Caso OP-016 / T-017: 4000 g de insumos; 3960 g envasados, 0 g recuperables, 40 g de merma.

INSERT INTO produccion.orden_produccion
    (id_receta, codigo_orden, fecha_creacion, fecha_programada, cantidad_objetivo_gramos, estado, observaciones)
VALUES
    (2, 'OP-016', '2027-01-04', '2027-01-04', 4000, 'Completada', 'Simulacion academica; objetivo nominal de entrada');

INSERT INTO produccion.lote_articulo
    (id_articulo, codigo_lote, fecha_ingreso, fecha_elaboracion, fecha_vencimiento, costo_unitario_gramo, observaciones)
VALUES
    (4, 'SIM-PT-016', '2027-01-05', '2027-01-05', '2027-12-01', 0.075758, 'Producto terminado simulado');

INSERT INTO produccion.tanda
    (id_orden, id_lote, codigo_tanda, cantidad_planificada_gramos, fecha_inicio, fecha_fin, estado, observaciones)
VALUES
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-016'), (SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-016'), 'T-017', 4000, '2027-01-04 08:00:00', '2027-01-05 09:40:00', 'Completada', 'Simulacion academica');

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-001'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), '2027-01-04 08:00:00', 4000);

INSERT INTO produccion.consumo_tanda
    (id_movimiento, id_ingrediente_previsto, costo_unitario_aplicado)
SELECT m.id_movimiento, l.id_articulo, l.costo_unitario_gramo
FROM produccion.movimiento_inventario m
JOIN produccion.lote_articulo l ON m.id_lote = l.id_lote
JOIN produccion.tanda t ON m.id_tanda = t.id_tanda
WHERE t.codigo_tanda = 'T-017' AND m.id_tipo_movimiento = 2;

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-016'), 3, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), '2027-01-05 09:00:00', 3960),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-016'), 9, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), '2027-01-05 09:00:00', 3960);

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_presentacion, id_tanda, fecha_movimiento, cantidad_gramos, costo_empaque_aplicado)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-016'), 8, 5, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), '2027-01-05 09:40:00', 3960, 2.50);

INSERT INTO produccion.ejecucion_proceso
    (id_tanda, id_proceso, id_maquina, id_presentacion, fecha_inicio, fecha_fin)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 3, 1, NULL, '2027-01-04 08:00:00', '2027-01-05 08:00:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 4, NULL, NULL, '2027-01-05 08:00:00', '2027-01-05 08:35:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 5, NULL, NULL, '2027-01-05 08:35:00', '2027-01-05 09:00:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 6, NULL, 5, '2027-01-05 09:00:00', '2027-01-05 09:40:00');

INSERT INTO produccion.participacion_proceso (id_ejecucion, id_persona)
SELECT ep.id_ejecucion, 1
FROM produccion.ejecucion_proceso ep
JOIN produccion.tanda t ON ep.id_tanda = t.id_tanda
WHERE t.codigo_tanda = 'T-017';

INSERT INTO produccion.costo_adicional_tanda
    (id_tanda, concepto, importe, es_estimado)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 'Electricidad', 15.00, TRUE),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 'Mano de obra', 40.00, TRUE),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-017'), 'Limpieza', 5.00, TRUE);

-- Caso OP-017 / T-018: 4000 g de insumos; 3500 g envasados, 400 g recuperables, 100 g de merma.

INSERT INTO produccion.orden_produccion
    (id_receta, codigo_orden, fecha_creacion, fecha_programada, cantidad_objetivo_gramos, estado, observaciones)
VALUES
    (3, 'OP-017', '2027-01-06', '2027-01-06', 4000, 'Completada', 'Simulacion academica; objetivo nominal de entrada');

INSERT INTO produccion.lote_articulo
    (id_articulo, codigo_lote, fecha_ingreso, fecha_elaboracion, fecha_vencimiento, costo_unitario_gramo, observaciones)
VALUES
    (9, 'SIM-PT-017', '2027-01-07', '2027-01-07', '2027-12-01', 0.058718, 'Producto terminado simulado'),
    (9, 'SIM-SOB-017', '2027-01-07', '2027-01-07', '2027-12-01', 0.058718, 'Sobrante recuperable simulado');

INSERT INTO produccion.tanda
    (id_orden, id_lote, codigo_tanda, cantidad_planificada_gramos, fecha_inicio, fecha_fin, estado, observaciones)
VALUES
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-017'), (SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-017'), 'T-018', 4000, '2027-01-06 08:00:00', '2027-01-07 09:40:00', 'Completada', 'Simulacion academica');

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-001'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-06 08:00:00', 1200),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-003'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-06 08:00:00', 400),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-004'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-06 08:00:00', 1000),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-002'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-06 08:00:00', 1400);

INSERT INTO produccion.consumo_tanda
    (id_movimiento, id_ingrediente_previsto, costo_unitario_aplicado)
SELECT m.id_movimiento, l.id_articulo, l.costo_unitario_gramo
FROM produccion.movimiento_inventario m
JOIN produccion.lote_articulo l ON m.id_lote = l.id_lote
JOIN produccion.tanda t ON m.id_tanda = t.id_tanda
WHERE t.codigo_tanda = 'T-018' AND m.id_tipo_movimiento = 2;

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-017'), 3, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-07 09:00:00', 3500),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-SOB-017'), 10, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-07 09:00:00', 400),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-017'), 9, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-07 09:00:00', 3500);

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_presentacion, id_tanda, fecha_movimiento, cantidad_gramos, costo_empaque_aplicado)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-017'), 8, 11, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), '2027-01-07 09:40:00', 3500, 3.80);

INSERT INTO produccion.ejecucion_proceso
    (id_tanda, id_proceso, id_maquina, id_presentacion, fecha_inicio, fecha_fin)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 3, 2, NULL, '2027-01-06 08:00:00', '2027-01-07 08:00:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 4, NULL, NULL, '2027-01-07 08:00:00', '2027-01-07 08:35:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 5, NULL, NULL, '2027-01-07 08:35:00', '2027-01-07 09:00:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 6, NULL, 11, '2027-01-07 09:00:00', '2027-01-07 09:40:00');

INSERT INTO produccion.participacion_proceso (id_ejecucion, id_persona)
SELECT ep.id_ejecucion, 2
FROM produccion.ejecucion_proceso ep
JOIN produccion.tanda t ON ep.id_tanda = t.id_tanda
WHERE t.codigo_tanda = 'T-018';

INSERT INTO produccion.costo_adicional_tanda
    (id_tanda, concepto, importe, es_estimado)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 'Electricidad', 16.00, TRUE),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 'Mano de obra', 42.00, TRUE),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-018'), 'Limpieza', 5.00, TRUE);

-- Caso OP-018 / T-019: 4000 g de insumos; 3920 g envasados, 0 g recuperables, 80 g de merma.

INSERT INTO produccion.orden_produccion
    (id_receta, codigo_orden, fecha_creacion, fecha_programada, cantidad_objetivo_gramos, estado, observaciones)
VALUES
    (7, 'OP-018', '2027-01-08', '2027-01-08', 4000, 'Completada', 'Simulacion academica; objetivo nominal de entrada');

INSERT INTO produccion.lote_articulo
    (id_articulo, codigo_lote, fecha_ingreso, fecha_elaboracion, fecha_vencimiento, costo_unitario_gramo, observaciones)
VALUES
    (13, 'SIM-PT-018', '2027-01-09', '2027-01-09', '2027-12-01', 0.096429, 'Producto terminado simulado');

INSERT INTO produccion.tanda
    (id_orden, id_lote, codigo_tanda, cantidad_planificada_gramos, fecha_inicio, fecha_fin, estado, observaciones)
VALUES
    ((SELECT id_orden FROM produccion.orden_produccion WHERE codigo_orden = 'OP-018'), (SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-018'), 'T-019', 4000, '2027-01-08 08:00:00', '2027-01-09 09:40:00', 'Completada', 'Simulacion academica');

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-001'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), '2027-01-08 08:00:00', 2800),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-MP-005'), 2, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), '2027-01-08 08:00:00', 1200);

INSERT INTO produccion.consumo_tanda
    (id_movimiento, id_ingrediente_previsto, costo_unitario_aplicado)
SELECT m.id_movimiento, l.id_articulo, l.costo_unitario_gramo
FROM produccion.movimiento_inventario m
JOIN produccion.lote_articulo l ON m.id_lote = l.id_lote
JOIN produccion.tanda t ON m.id_tanda = t.id_tanda
WHERE t.codigo_tanda = 'T-019' AND m.id_tipo_movimiento = 2;

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_tanda, fecha_movimiento, cantidad_gramos)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-018'), 3, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), '2027-01-09 09:00:00', 3920),
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-018'), 9, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), '2027-01-09 09:00:00', 3920);

INSERT INTO produccion.movimiento_inventario
    (id_lote, id_tipo_movimiento, id_presentacion, id_tanda, fecha_movimiento, cantidad_gramos, costo_empaque_aplicado)
VALUES
    ((SELECT id_lote FROM produccion.lote_articulo WHERE codigo_lote = 'SIM-PT-018'), 8, 8, (SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), '2027-01-09 09:40:00', 3920, 2.20);

INSERT INTO produccion.ejecucion_proceso
    (id_tanda, id_proceso, id_maquina, id_presentacion, fecha_inicio, fecha_fin)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 3, 1, NULL, '2027-01-08 08:00:00', '2027-01-09 08:00:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 4, NULL, NULL, '2027-01-09 08:00:00', '2027-01-09 08:35:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 5, NULL, NULL, '2027-01-09 08:35:00', '2027-01-09 09:00:00'),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 6, NULL, 8, '2027-01-09 09:00:00', '2027-01-09 09:40:00');

INSERT INTO produccion.participacion_proceso (id_ejecucion, id_persona)
SELECT ep.id_ejecucion, 3
FROM produccion.ejecucion_proceso ep
JOIN produccion.tanda t ON ep.id_tanda = t.id_tanda
WHERE t.codigo_tanda = 'T-019';

INSERT INTO produccion.costo_adicional_tanda
    (id_tanda, concepto, importe, es_estimado)
VALUES
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 'Electricidad', 17.00, TRUE),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 'Mano de obra', 44.00, TRUE),
    ((SELECT id_tanda FROM produccion.tanda WHERE codigo_tanda = 'T-019'), 'Limpieza', 5.00, TRUE);

COMMIT;

-- Verificación de las tablas del módulo.
SELECT 'unidad_medida' AS tabla, COUNT(*) AS registros FROM produccion.unidad_medida
UNION ALL
SELECT 'categoria_producto' AS tabla, COUNT(*) AS registros FROM produccion.categoria_producto
UNION ALL
SELECT 'articulo' AS tabla, COUNT(*) AS registros FROM produccion.articulo
UNION ALL
SELECT 'producto' AS tabla, COUNT(*) AS registros FROM produccion.producto
UNION ALL
SELECT 'ingrediente' AS tabla, COUNT(*) AS registros FROM produccion.ingrediente
UNION ALL
SELECT 'receta' AS tabla, COUNT(*) AS registros FROM produccion.receta
UNION ALL
SELECT 'detalle_receta' AS tabla, COUNT(*) AS registros FROM produccion.detalle_receta
UNION ALL
SELECT 'presentacion' AS tabla, COUNT(*) AS registros FROM produccion.presentacion
UNION ALL
SELECT 'lote_articulo' AS tabla, COUNT(*) AS registros FROM produccion.lote_articulo
UNION ALL
SELECT 'tipo_movimiento' AS tabla, COUNT(*) AS registros FROM produccion.tipo_movimiento
UNION ALL
SELECT 'orden_produccion' AS tabla, COUNT(*) AS registros FROM produccion.orden_produccion
UNION ALL
SELECT 'tanda' AS tabla, COUNT(*) AS registros FROM produccion.tanda
UNION ALL
SELECT 'maquila' AS tabla, COUNT(*) AS registros FROM produccion.maquila
UNION ALL
SELECT 'movimiento_inventario' AS tabla, COUNT(*) AS registros FROM produccion.movimiento_inventario
UNION ALL
SELECT 'consumo_tanda' AS tabla, COUNT(*) AS registros FROM produccion.consumo_tanda
UNION ALL
SELECT 'maquina' AS tabla, COUNT(*) AS registros FROM produccion.maquina
UNION ALL
SELECT 'proceso' AS tabla, COUNT(*) AS registros FROM produccion.proceso
UNION ALL
SELECT 'persona' AS tabla, COUNT(*) AS registros FROM produccion.persona
UNION ALL
SELECT 'receta_proceso' AS tabla, COUNT(*) AS registros FROM produccion.receta_proceso
UNION ALL
SELECT 'ejecucion_proceso' AS tabla, COUNT(*) AS registros FROM produccion.ejecucion_proceso
UNION ALL
SELECT 'participacion_proceso' AS tabla, COUNT(*) AS registros FROM produccion.participacion_proceso
UNION ALL
SELECT 'costo_adicional_tanda' AS tabla, COUNT(*) AS registros FROM produccion.costo_adicional_tanda
UNION ALL
SELECT 'costo_empaque' AS tabla, COUNT(*) AS registros FROM produccion.costo_empaque
UNION ALL
SELECT 'precio_referencia' AS tabla, COUNT(*) AS registros FROM produccion.precio_referencia
ORDER BY tabla;
