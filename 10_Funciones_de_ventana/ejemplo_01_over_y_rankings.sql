-- Tema 10, ejemplo 1: OVER, PARTITION BY y rankings.

-- Cada empleado con el promedio de su sucursal y la diferencia contra ese promedio.
SELECT nombre, apellido, sucursal, salario_mensual,
       ROUND(AVG(salario_mensual) OVER (PARTITION BY sucursal), 2) AS promedio_sucursal,
       ROUND(salario_mensual - AVG(salario_mensual) OVER (PARTITION BY sucursal), 2) AS diferencia
FROM empleados
ORDER BY sucursal, salario_mensual DESC;

-- Ranking de salarios: fijate cómo tratan los empates ROW_NUMBER, RANK y DENSE_RANK.
SELECT nombre, apellido, salario_mensual,
       ROW_NUMBER() OVER (ORDER BY salario_mensual DESC) AS fila,
       RANK()       OVER (ORDER BY salario_mensual DESC) AS rank,
       DENSE_RANK() OVER (ORDER BY salario_mensual DESC) AS dense_rank
FROM empleados;

-- El producto más vendido (en unidades) de cada categoría.
SELECT categoria, producto, unidades
FROM (
    SELECT cat.nombre AS categoria, p.nombre AS producto, SUM(d.cantidad) AS unidades,
           ROW_NUMBER() OVER (PARTITION BY cat.nombre ORDER BY SUM(d.cantidad) DESC) AS puesto
    FROM detalle_ventas d
    JOIN productos p    ON p.id = d.producto_id
    JOIN categorias cat ON cat.id = p.categoria_id
    GROUP BY cat.nombre, p.nombre
) t
WHERE puesto = 1
ORDER BY unidades DESC;

-- Clientes repartidos en 4 grupos según lo que han comprado (NTILE).
SELECT c.nombre,
       ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2) AS total,
       NTILE(4) OVER (ORDER BY SUM(d.cantidad * d.precio_unitario - d.descuento) DESC) AS cuartil
FROM clientes c
JOIN ventas v         ON v.cliente_id = c.id
JOIN detalle_ventas d ON d.venta_id = v.id
GROUP BY c.id, c.nombre
ORDER BY total DESC;
