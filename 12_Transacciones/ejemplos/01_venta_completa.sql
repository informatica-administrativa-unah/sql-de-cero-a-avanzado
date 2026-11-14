-- Tema 12, ejemplo 1: registrar una venta completa dentro de una transacción.
-- Este archivo cambia la base. Para volver a empezar: python datos/crear_bd.py
-- Correlo con: python datos/correr.py 12_Transacciones/ejemplos/01_venta_completa.sql

PRAGMA foreign_keys = ON;

-- Cómo está el inventario antes.
SELECT producto_id, sucursal, existencia
FROM inventario
WHERE sucursal = 'Tegucigalpa' AND producto_id IN (1, 5);

BEGIN;

INSERT INTO ventas (cliente_id, empleado_id, fecha, sucursal, metodo_pago)
VALUES (9, 5, '2026-07-06', 'Tegucigalpa', 'Transferencia');

INSERT INTO detalle_ventas (venta_id, producto_id, cantidad, precio_unitario)
VALUES ((SELECT MAX(id) FROM ventas), 1, 1, 18500),
       ((SELECT MAX(id) FROM ventas), 5, 1, 650);

UPDATE inventario SET existencia = existencia - 1
WHERE sucursal = 'Tegucigalpa' AND producto_id IN (1, 5);

COMMIT;

-- Después: la venta existe y el inventario bajó, todo junto.
SELECT v.id, v.fecha, d.producto_id, d.cantidad
FROM ventas v JOIN detalle_ventas d ON d.venta_id = v.id
WHERE v.id = (SELECT MAX(id) FROM ventas);

SELECT producto_id, sucursal, existencia
FROM inventario
WHERE sucursal = 'Tegucigalpa' AND producto_id IN (1, 5);
