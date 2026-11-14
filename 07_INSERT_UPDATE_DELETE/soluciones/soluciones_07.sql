-- Tema 07. Soluciones
-- Corrélas sobre una base recién creada: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

-- Ejercicio 1
INSERT INTO clientes (nombre, tipo, rtn, ciudad, departamento, telefono, correo, fecha_registro)
VALUES ('Keila Rodríguez', 'Persona', NULL, 'Puerto Cortés', 'Cortés',
        '9455-6611', 'keila.rodriguez@correo.hn', '2026-07-03');

SELECT * FROM clientes WHERE nombre = 'Keila Rodríguez';

-- Ejercicio 2
INSERT INTO ventas (cliente_id, empleado_id, fecha, sucursal, metodo_pago)
VALUES ((SELECT id FROM clientes WHERE nombre = 'Keila Rodríguez'), 9, '2026-07-03', 'San Pedro Sula', 'Tarjeta');

-- last_insert_rowid() es el id de la venta que acabamos de crear.
INSERT INTO detalle_ventas (venta_id, producto_id, cantidad, precio_unitario)
VALUES (last_insert_rowid(), 7, 2, (SELECT precio FROM productos WHERE id = 7));

-- Ojo: después del INSERT anterior, last_insert_rowid() ya es el id del detalle.
-- Por eso aquí usamos la venta con el id más alto, que es la que acabamos de crear.
INSERT INTO detalle_ventas (venta_id, producto_id, cantidad, precio_unitario)
VALUES ((SELECT MAX(id) FROM ventas), 6, 1, (SELECT precio FROM productos WHERE id = 6));

SELECT v.id, v.fecha, d.producto_id, d.cantidad, d.precio_unitario
FROM ventas v JOIN detalle_ventas d ON d.venta_id = v.id
WHERE v.id = (SELECT MAX(id) FROM ventas);

-- Ejercicio 3
UPDATE inventario SET existencia = existencia - 2
WHERE producto_id = 7 AND sucursal = 'San Pedro Sula';

UPDATE inventario SET existencia = existencia - 1
WHERE producto_id = 6 AND sucursal = 'San Pedro Sula';

SELECT * FROM inventario WHERE sucursal = 'San Pedro Sula' AND producto_id IN (6, 7);

-- Ejercicio 4
SELECT nombre, apellido, fecha_ingreso, salario_mensual
FROM empleados
WHERE fecha_ingreso < date('2026-07-01', '-5 years');

UPDATE empleados
SET salario_mensual = ROUND(salario_mensual * 1.08, 2)
WHERE fecha_ingreso < date('2026-07-01', '-5 years')
RETURNING nombre, apellido, salario_mensual;

-- Ejercicio 5
-- En una base recién creada todas las categorías tienen productos y no se borra nada.
-- Agregamos una vacía para ver que funciona.
INSERT INTO categorias (nombre) VALUES ('Software');

DELETE FROM categorias
WHERE NOT EXISTS (SELECT 1 FROM productos p WHERE p.categoria_id = categorias.id)
RETURNING id, nombre;
