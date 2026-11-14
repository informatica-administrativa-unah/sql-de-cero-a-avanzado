-- Tema 12. Soluciones
-- Corrélas sobre una base recién creada: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

-- Ejercicio 1
SELECT producto_id, sucursal, existencia FROM inventario
WHERE producto_id = 11 AND sucursal IN ('Tegucigalpa', 'La Ceiba');

BEGIN;
UPDATE inventario SET existencia = existencia - 3
WHERE producto_id = 11 AND sucursal = 'Tegucigalpa';
UPDATE inventario SET existencia = existencia + 3
WHERE producto_id = 11 AND sucursal = 'La Ceiba';
COMMIT;

SELECT producto_id, sucursal, existencia FROM inventario
WHERE producto_id = 11 AND sucursal IN ('Tegucigalpa', 'La Ceiba');
-- Si Tegucigalpa tuviera menos de 3 resmas, el CHECK (existencia >= 0) haría fallar el primer UPDATE
-- y un programa haría ROLLBACK, así no aparecen resmas de la nada en La Ceiba.

-- Ejercicio 2
SELECT v.id, v.sucursal, d.producto_id, d.cantidad
FROM ventas v JOIN detalle_ventas d ON d.venta_id = v.id
WHERE v.id = 64;

BEGIN;

UPDATE inventario
SET existencia = existencia + (
    SELECT d.cantidad FROM detalle_ventas d
    WHERE d.venta_id = 64 AND d.producto_id = inventario.producto_id
)
WHERE sucursal = (SELECT sucursal FROM ventas WHERE id = 64)
  AND producto_id IN (SELECT producto_id FROM detalle_ventas WHERE venta_id = 64);

DELETE FROM detalle_ventas WHERE venta_id = 64;
DELETE FROM ventas WHERE id = 64;

COMMIT;

SELECT COUNT(*) AS ventas_restantes FROM ventas;

-- Ejercicio 3
BEGIN;
DELETE FROM clientes WHERE id NOT IN (SELECT cliente_id FROM ventas);
SELECT COUNT(*) AS clientes_dentro_de_la_transaccion FROM clientes;
ROLLBACK;

SELECT COUNT(*) AS clientes_despues_del_rollback FROM clientes;

-- Ejercicio 4
-- Nada. Como no se llegó al COMMIT, el motor deshace la transacción completa:
-- la venta, su detalle y el inventario quedan exactamente como estaban antes del BEGIN.
-- Sin transacción, la venta habría desaparecido y el inventario quizá no, o al revés.
