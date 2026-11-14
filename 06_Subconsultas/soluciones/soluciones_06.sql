-- Tema 06. Soluciones

-- Ejercicio 1
SELECT nombre, apellido, salario_mensual
FROM empleados
WHERE salario_mensual < (SELECT AVG(salario_mensual) FROM empleados)
ORDER BY salario_mensual;

-- Ejercicio 2
-- Si hubiera dos ventas el mismo último día, esta consulta trae a los dos clientes.
SELECT nombre
FROM clientes
WHERE id IN (
    SELECT cliente_id FROM ventas
    WHERE fecha = (SELECT MAX(fecha) FROM ventas)
);

-- Ejercicio 3
SELECT c.nombre
FROM clientes c
WHERE NOT EXISTS (SELECT 1 FROM ventas v WHERE v.cliente_id = c.id);

-- Ejercicio 4
SELECT nombre, precio
FROM productos
WHERE categoria_id IN (SELECT id FROM categorias WHERE nombre = 'Papelería');

-- Ejercicio 5
SELECT p.nombre,
       p.precio,
       COALESCE((SELECT SUM(d.cantidad) FROM detalle_ventas d WHERE d.producto_id = p.id), 0) AS unidades
FROM productos p
ORDER BY unidades DESC;

-- Ejercicio 6
SELECT t.empleado_id, ROUND(t.total, 2) AS total
FROM (
    SELECT v.empleado_id, SUM(d.cantidad * d.precio_unitario - d.descuento) AS total
    FROM ventas v
    JOIN detalle_ventas d ON d.venta_id = v.id
    GROUP BY v.empleado_id
) t
WHERE t.total > (
    SELECT AVG(total) FROM (
        SELECT SUM(d.cantidad * d.precio_unitario - d.descuento) AS total
        FROM ventas v
        JOIN detalle_ventas d ON d.venta_id = v.id
        GROUP BY v.empleado_id
    )
)
ORDER BY total DESC;
