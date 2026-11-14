-- Tema 11, ejemplo 1: CTE con WITH.

-- Ventas que superan el ticket promedio, en versión legible.
WITH totales AS (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
),
promedio AS (
    SELECT AVG(total) AS valor FROM totales
)
SELECT t.venta_id, ROUND(t.total, 2) AS total, ROUND(p.valor, 2) AS promedio
FROM totales t
CROSS JOIN promedio p
WHERE t.total > p.valor
ORDER BY t.total DESC;

-- Reporte de cartera: clientes que compran al crédito, cuánto han comprado así
-- y cuándo fue su última compra. Cada CTE es un paso.
WITH credito AS (
    SELECT v.cliente_id, SUM(d.cantidad * d.precio_unitario - d.descuento) AS monto
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    WHERE v.metodo_pago = 'Crédito'
    GROUP BY v.cliente_id
),
ultima AS (
    SELECT cliente_id, MAX(fecha) AS ultima_compra
    FROM ventas
    GROUP BY cliente_id
)
SELECT c.nombre, ROUND(cr.monto, 2) AS comprado_al_credito, u.ultima_compra
FROM credito cr
JOIN clientes c ON c.id = cr.cliente_id
JOIN ultima u   ON u.cliente_id = cr.cliente_id
ORDER BY comprado_al_credito DESC;

-- Filtrar una función de ventana: los 2 productos más vendidos por sucursal.
WITH ranking AS (
    SELECT v.sucursal, p.nombre AS producto, SUM(d.cantidad) AS unidades,
           ROW_NUMBER() OVER (PARTITION BY v.sucursal ORDER BY SUM(d.cantidad) DESC) AS puesto
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    JOIN productos p      ON p.id = d.producto_id
    GROUP BY v.sucursal, p.nombre
)
SELECT sucursal, puesto, producto, unidades
FROM ranking
WHERE puesto <= 2
ORDER BY sucursal, puesto;
