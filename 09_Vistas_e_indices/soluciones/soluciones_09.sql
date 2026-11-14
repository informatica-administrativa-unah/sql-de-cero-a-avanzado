-- Tema 09. Soluciones

-- Ejercicio 1
DROP VIEW IF EXISTS v_planilla_neta;

CREATE VIEW v_planilla_neta AS
SELECT p.periodo,
       e.nombre || ' ' || e.apellido AS empleado,
       d.nombre AS departamento,
       p.salario_base + p.horas_extra + p.bonificacion AS ingresos,
       p.deduccion_ihss + p.deduccion_rap + p.deduccion_isr AS deducciones,
       p.salario_base + p.horas_extra + p.bonificacion
         - p.deduccion_ihss - p.deduccion_rap - p.deduccion_isr AS neto
FROM planilla p
JOIN empleados e     ON e.id = p.empleado_id
JOIN departamentos d ON d.id = e.departamento_id;

SELECT * FROM v_planilla_neta WHERE periodo = '2026-04' ORDER BY neto DESC;

-- Ejercicio 2
SELECT departamento, ROUND(SUM(neto), 2) AS neto_total
FROM v_planilla_neta
WHERE periodo = '2026-05'
GROUP BY departamento
ORDER BY neto_total DESC;

-- Ejercicio 3
DROP VIEW IF EXISTS v_stock_bajo;

CREATE VIEW v_stock_bajo AS
SELECT p.nombre AS producto, i.sucursal, i.existencia, i.stock_minimo,
       i.stock_minimo - i.existencia AS faltan
FROM inventario i
JOIN productos p ON p.id = i.producto_id
WHERE p.activo = 1
  AND i.existencia < i.stock_minimo;

SELECT * FROM v_stock_bajo ORDER BY faltan DESC;

-- Ejercicio 4
EXPLAIN QUERY PLAN
SELECT * FROM detalle_ventas WHERE producto_id = 4;

DROP INDEX IF EXISTS idx_detalle_producto;
CREATE INDEX idx_detalle_producto ON detalle_ventas (producto_id);

EXPLAIN QUERY PLAN
SELECT * FROM detalle_ventas WHERE producto_id = 4;
-- Antes: SCAN detalle_ventas (lee toda la tabla).
-- Después: SEARCH detalle_ventas USING INDEX idx_detalle_producto (producto_id=?).

-- Ejercicio 5
-- Casi no tiene sentido: tipo solo tiene dos valores ('Persona' y 'Empresa'),
-- así que el índice descarta muy pocas filas y la tabla es chica.
-- Lo que sí hace es volver un poco más lentos los INSERT y UPDATE de clientes.
