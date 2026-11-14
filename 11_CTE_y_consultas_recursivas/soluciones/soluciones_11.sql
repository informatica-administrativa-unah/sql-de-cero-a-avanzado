-- Tema 11. Soluciones

-- Ejercicio 1
WITH totales AS (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
)
SELECT CASE
           WHEN total < 5000   THEN 'Menos de 5000'
           WHEN total <= 20000 THEN 'De 5000 a 20000'
           ELSE 'Más de 20000'
       END AS rango,
       COUNT(*) AS ventas
FROM totales
GROUP BY rango
ORDER BY MIN(total);

-- Ejercicio 2
WITH ventas_suc AS (
    SELECT v.sucursal, SUM(d.cantidad * d.precio_unitario - d.descuento) AS ventas
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    WHERE v.fecha BETWEEN '2026-04-01' AND '2026-06-30'
    GROUP BY v.sucursal
),
planilla_suc AS (
    SELECT e.sucursal, SUM(p.salario_base + p.horas_extra + p.bonificacion) AS planilla
    FROM planilla p
    JOIN empleados e ON e.id = p.empleado_id
    GROUP BY e.sucursal
)
SELECT vs.sucursal,
       ROUND(vs.ventas, 2)  AS ventas,
       ROUND(ps.planilla, 2) AS planilla,
       ROUND(vs.ventas / ps.planilla, 2) AS veces_que_cubre
FROM ventas_suc vs
JOIN planilla_suc ps ON ps.sucursal = vs.sucursal
ORDER BY veces_que_cubre DESC;
-- Ojo: Tegucigalpa carga con la gerencia y las áreas de apoyo, por eso su planilla pesa más.
-- Y esto compara ventas con planilla, no es la ganancia de la sucursal.

-- Ejercicio 3
WITH RECURSIVE equipo AS (
    SELECT id, nombre, apellido, puesto
    FROM empleados
    WHERE jefe_id = 2

    UNION ALL

    SELECT e.id, e.nombre, e.apellido, e.puesto
    FROM empleados e
    JOIN equipo q ON e.jefe_id = q.id
)
SELECT * FROM equipo ORDER BY id;

-- Ejercicio 4
WITH RECURSIVE jefes AS (
    SELECT id, nombre, apellido, puesto, jefe_id, 0 AS escalon
    FROM empleados
    WHERE id = 11

    UNION ALL

    SELECT e.id, e.nombre, e.apellido, e.puesto, e.jefe_id, j.escalon + 1
    FROM empleados e
    JOIN jefes j ON e.id = j.jefe_id
)
SELECT escalon, nombre, apellido, puesto FROM jefes ORDER BY escalon;

-- Ejercicio 5
WITH RECURSIVE dias(dia) AS (
    SELECT '2026-06-01'
    UNION ALL
    SELECT date(dia, '+1 day') FROM dias WHERE dia < '2026-06-30'
)
SELECT d.dia, COUNT(v.id) AS ventas
FROM dias d
LEFT JOIN ventas v ON v.fecha = d.dia
GROUP BY d.dia
ORDER BY d.dia;
