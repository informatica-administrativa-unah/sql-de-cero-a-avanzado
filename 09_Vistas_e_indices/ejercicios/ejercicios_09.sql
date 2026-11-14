-- Tema 09. Ejercicios

-- Ejercicio 1
-- Creá la vista v_planilla_neta con: periodo, nombre completo del empleado, departamento,
-- total de ingresos (salario_base + horas_extra + bonificacion),
-- total de deducciones (ihss + rap + isr) y neto a pagar.

-- Resultado esperado: 16 filas en ese orden, con las columnas periodo, empleado, departamento, ingresos, deducciones, neto.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 2
-- Usando la vista del ejercicio 1, mostrá el neto total por departamento en mayo de 2026.

-- Resultado esperado: 6 filas en ese orden, con las columnas departamento, neto_total.

-- Tu respuesta:


-- Ejercicio 3
-- Creá la vista v_stock_bajo con producto, sucursal, existencia, stock_minimo
-- y cuántas unidades faltan para llegar al mínimo, solo de productos activos.

-- Resultado esperado: 12 filas en ese orden, con las columnas producto, sucursal, existencia, stock_minimo, faltan.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 4
-- Mirá con EXPLAIN QUERY PLAN cómo se resuelve:
--   SELECT * FROM detalle_ventas WHERE producto_id = 4;
-- Creá un índice que ayude y volvé a mirar el plan. Anotá en un comentario qué cambió.

-- Resultado esperado: 1 fila, con las columnas id, parent, notused, detail.

-- Tu respuesta:


-- Ejercicio 5
-- ¿Tiene sentido un índice sobre clientes(tipo)? Respondé en un comentario por qué sí o por qué no.

-- Revisión automática: no, este se responde en un comentario.

-- Tu respuesta:

