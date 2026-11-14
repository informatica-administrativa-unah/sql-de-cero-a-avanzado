-- Tema 11, ejemplo 2: consultas recursivas.

-- Organigrama completo con nivel y la cadena de mando de cada persona.
WITH RECURSIVE organigrama AS (
    SELECT id, nombre || ' ' || apellido AS empleado, puesto, 1 AS nivel,
           nombre AS cadena
    FROM empleados
    WHERE jefe_id IS NULL

    UNION ALL

    SELECT e.id, e.nombre || ' ' || e.apellido, e.puesto, o.nivel + 1,
           o.cadena || ' > ' || e.nombre
    FROM empleados e
    JOIN organigrama o ON e.jefe_id = o.id
)
SELECT nivel, substr('            ', 1, (nivel - 1) * 3) || empleado AS empleado, puesto, cadena
FROM organigrama
ORDER BY cadena;

-- Todos los meses del semestre, con sus ventas. Si un mes no tuviera ventas, saldría con 0.
WITH RECURSIVE meses(inicio) AS (
    SELECT '2026-01-01'
    UNION ALL
    SELECT date(inicio, '+1 month') FROM meses WHERE inicio < '2026-06-01'
)
SELECT strftime('%Y-%m', m.inicio) AS mes, COUNT(v.id) AS ventas
FROM meses m
LEFT JOIN ventas v ON strftime('%Y-%m', v.fecha) = strftime('%Y-%m', m.inicio)
GROUP BY mes
ORDER BY mes;

-- Una tabla de cuotas: un crédito de 18500 lempiras a 6 cuotas iguales, sin intereses.
WITH RECURSIVE cuotas(numero, fecha, saldo) AS (
    SELECT 1, '2026-07-15', 18500.0
    UNION ALL
    SELECT numero + 1, date(fecha, '+1 month'), saldo - 18500.0 / 6
    FROM cuotas
    WHERE numero < 6
)
SELECT numero, fecha, ROUND(18500.0 / 6, 2) AS cuota, ROUND(saldo, 2) AS saldo_antes_de_pagar
FROM cuotas;
