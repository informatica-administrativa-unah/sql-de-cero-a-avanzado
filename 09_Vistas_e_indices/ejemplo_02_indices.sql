-- Tema 09, ejemplo 2: índices y EXPLAIN QUERY PLAN.
-- Este archivo crea objetos nuevos en la base. Para volver a empezar: python datos/crear_bd.py

DROP INDEX IF EXISTS idx_ventas_cliente;

-- Sin índice: el plan dice SCAN ventas (lee toda la tabla).
EXPLAIN QUERY PLAN
SELECT * FROM ventas WHERE cliente_id = 7;

CREATE INDEX idx_ventas_cliente ON ventas (cliente_id);

-- Con índice: el plan dice SEARCH ventas USING INDEX idx_ventas_cliente.
EXPLAIN QUERY PLAN
SELECT * FROM ventas WHERE cliente_id = 7;

-- Índice compuesto para reportes por sucursal y fecha.
DROP INDEX IF EXISTS idx_ventas_sucursal_fecha;
CREATE INDEX idx_ventas_sucursal_fecha ON ventas (sucursal, fecha);

EXPLAIN QUERY PLAN
SELECT * FROM ventas WHERE sucursal = 'La Ceiba' AND fecha >= '2026-04-01';

-- Solo por fecha no lo puede aprovechar para buscar: la primera columna del índice es sucursal.
EXPLAIN QUERY PLAN
SELECT * FROM ventas WHERE fecha >= '2026-04-01';

-- Índices que existen (los sqlite_autoindex los crea SQLite para PRIMARY KEY compuestas y UNIQUE).
SELECT name, tbl_name FROM sqlite_master WHERE type = 'index' ORDER BY tbl_name;
