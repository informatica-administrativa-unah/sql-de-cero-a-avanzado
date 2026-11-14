-- Tema 06, ejemplo 2: subconsultas en el FROM y en el SELECT.

-- Ticket promedio: primero el total de cada venta, después el promedio de esos totales.
SELECT ROUND(AVG(total), 2) AS ticket_promedio,
       ROUND(MAX(total), 2) AS venta_mas_grande
FROM (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
) t;

-- Fecha de la última compra de cada cliente.
SELECT c.nombre,
       (SELECT MAX(v.fecha) FROM ventas v WHERE v.cliente_id = c.id) AS ultima_compra
FROM clientes c
ORDER BY ultima_compra DESC;

-- Ventas que superan el ticket promedio.
SELECT venta_id, ROUND(total, 2) AS total
FROM (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
) t
WHERE total > (
    SELECT AVG(total) FROM (
        SELECT SUM(cantidad * precio_unitario - descuento) AS total
        FROM detalle_ventas
        GROUP BY venta_id
    )
)
ORDER BY total DESC;
