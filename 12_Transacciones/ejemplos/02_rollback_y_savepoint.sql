-- Tema 12, ejemplo 2: ROLLBACK y SAVEPOINT.
-- Correlo con: python datos/correr.py 12_Transacciones/ejemplos/02_rollback_y_savepoint.sql

PRAGMA foreign_keys = ON;

-- ROLLBACK: subimos todos los precios 50 % "por error" y nos arrepentimos.
SELECT id, nombre, precio FROM productos WHERE id <= 3;

BEGIN;
UPDATE productos SET precio = precio * 1.5;
SELECT id, nombre, precio FROM productos WHERE id <= 3;   -- dentro de la transacción se ve el cambio
ROLLBACK;

SELECT id, nombre, precio FROM productos WHERE id <= 3;   -- y aquí ya volvió a como estaba

-- SAVEPOINT: un ajuste de planilla donde solo una parte estaba mal.
SELECT empleado_id, periodo, horas_extra, bonificacion
FROM planilla WHERE periodo = '2026-06' AND empleado_id IN (5, 6);

BEGIN;

UPDATE planilla SET horas_extra = horas_extra + 900
WHERE periodo = '2026-06' AND empleado_id = 5;

SAVEPOINT antes_del_bono;

-- Este bono era para otra persona.
UPDATE planilla SET bonificacion = bonificacion + 2000
WHERE periodo = '2026-06' AND empleado_id = 5;

ROLLBACK TO antes_del_bono;   -- se deshace solo el bono, las horas extra se quedan

UPDATE planilla SET bonificacion = bonificacion + 2000
WHERE periodo = '2026-06' AND empleado_id = 6;

COMMIT;

SELECT empleado_id, periodo, horas_extra, bonificacion
FROM planilla WHERE periodo = '2026-06' AND empleado_id IN (5, 6);
