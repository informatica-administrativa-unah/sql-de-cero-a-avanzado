-- Tema 10, ejemplo 2: acumulados, LAG y promedio móvil.

-- Ventas por mes, acumulado del semestre, diferencia contra el mes anterior
-- y promedio móvil de 3 meses.
SELECT mes,
       ROUND(total, 2) AS total,
       ROUND(SUM(total) OVER (ORDER BY mes), 2) AS acumulado,
       ROUND(total - LAG(total) OVER (ORDER BY mes), 2) AS vs_mes_anterior,
       ROUND(AVG(total) OVER (ORDER BY mes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS promedio_movil_3
FROM (
    SELECT strftime('%Y-%m', v.fecha) AS mes,
           SUM(d.cantidad * d.precio_unitario - d.descuento) AS total
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    GROUP BY mes
) t
ORDER BY mes;

-- Por sucursal: el acumulado vuelve a cero en cada sucursal gracias a PARTITION BY.
SELECT sucursal, mes, ROUND(total, 2) AS total,
       ROUND(SUM(total) OVER (PARTITION BY sucursal ORDER BY mes), 2) AS acumulado_sucursal
FROM (
    SELECT v.sucursal, strftime('%Y-%m', v.fecha) AS mes,
           SUM(d.cantidad * d.precio_unitario - d.descuento) AS total
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    GROUP BY v.sucursal, mes
) t
ORDER BY sucursal, mes;

-- Días entre una compra y la siguiente del mismo cliente.
SELECT c.nombre, v.fecha,
       LAG(v.fecha) OVER (PARTITION BY v.cliente_id ORDER BY v.fecha) AS compra_anterior,
       CAST(julianday(v.fecha)
            - julianday(LAG(v.fecha) OVER (PARTITION BY v.cliente_id ORDER BY v.fecha)) AS INTEGER) AS dias
FROM ventas v
JOIN clientes c ON c.id = v.cliente_id
WHERE c.nombre IN ('Ferretería Los Pinos', 'Ricardo Velásquez')
ORDER BY c.nombre, v.fecha;
