-- Tema 07, ejemplo 2: UPDATE, DELETE y UPSERT.
-- Este archivo cambia la base. Para volver a empezar: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

-- Primero el SELECT con el mismo WHERE, para ver qué vamos a tocar.
SELECT id, nombre, precio FROM productos WHERE categoria_id = 3;

-- Subir 5 % la papelería.
UPDATE productos
SET precio = ROUND(precio * 1.05, 2)
WHERE categoria_id = 3
RETURNING id, nombre, precio;

-- Descontinuar la pizarra (no se borra, se marca como inactiva).
UPDATE productos SET activo = 0 WHERE id = 21 RETURNING id, nombre, activo;

-- UPSERT: llegan 10 laptops a La Ceiba. Si la fila existe, se suman.
SELECT * FROM inventario WHERE producto_id = 1 AND sucursal = 'La Ceiba';

INSERT INTO inventario (producto_id, sucursal, existencia, stock_minimo)
VALUES (1, 'La Ceiba', 10, 3)
ON CONFLICT (producto_id, sucursal)
DO UPDATE SET existencia = existencia + excluded.existencia;

SELECT * FROM inventario WHERE producto_id = 1 AND sucursal = 'La Ceiba';

-- DELETE: un cliente que se registró por error y no tiene ventas.
INSERT INTO clientes (nombre, tipo, ciudad, departamento, fecha_registro)
VALUES ('Cliente de prueba', 'Persona', 'Tegucigalpa', 'Francisco Morazán', '2026-07-02');

SELECT id, nombre FROM clientes WHERE nombre = 'Cliente de prueba';
DELETE FROM clientes WHERE nombre = 'Cliente de prueba';

-- Esto en cambio fallaría, porque el cliente 1 tiene ventas y la llave foránea lo protege:
-- DELETE FROM clientes WHERE id = 1;
-- Error: FOREIGN KEY constraint failed
