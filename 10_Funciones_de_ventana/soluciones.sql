-- Tema 10. Soluciones

-- Ejercicio 1
SELECT c.nombre, v.fecha,
       ROW_NUMBER() OVER (PARTITION BY v.cliente_id ORDER BY v.fecha, v.id) AS numero_compra
FROM ventas v
JOIN clientes c ON c.id = v.cliente_id
ORDER BY c.nombre, numero_compra;

-- Ejercicio 2
SELECT sucursal, vendedor, total
FROM (
    SELECT v.sucursal,
           e.nombre || ' ' || e.apellido AS vendedor,
           ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2) AS total,
           RANK() OVER (PARTITION BY v.sucursal
                        ORDER BY SUM(d.cantidad * d.precio_unitario - d.descuento) DESC) AS puesto
    FROM ventas v
    JOIN empleados e      ON e.id = v.empleado_id
    JOIN detalle_ventas d ON d.venta_id = v.id
    GROUP BY v.sucursal, e.id, vendedor
) t
WHERE puesto = 1;

-- Ejercicio 3
SELECT cat.nombre AS categoria, p.nombre AS producto, p.precio,
       ROUND(AVG(p.precio) OVER (PARTITION BY p.categoria_id), 2) AS promedio_categoria,
       DENSE_RANK() OVER (PARTITION BY p.categoria_id ORDER BY p.precio DESC) AS puesto
FROM productos p
JOIN categorias cat ON cat.id = p.categoria_id
ORDER BY cat.nombre, puesto;

-- Ejercicio 4
SELECT periodo,
       ROUND(neto, 2) AS neto,
       ROUND(neto - LAG(neto) OVER (ORDER BY periodo), 2) AS diferencia
FROM (
    SELECT periodo,
           SUM(salario_base + horas_extra + bonificacion
               - deduccion_ihss - deduccion_rap - deduccion_isr) AS neto
    FROM planilla
    GROUP BY periodo
) t
ORDER BY periodo;

-- Ejercicio 5
SELECT sucursal,
       ROUND(total, 2) AS total,
       ROUND(total * 100.0 / SUM(total) OVER (), 1) AS porcentaje
FROM (
    SELECT v.sucursal, SUM(d.cantidad * d.precio_unitario - d.descuento) AS total
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    GROUP BY v.sucursal
) t
ORDER BY total DESC;
