-- Tema 05. Soluciones

-- Ejercicio 1
SELECT p.nombre AS producto, cat.nombre AS categoria, p.precio
FROM productos p
JOIN categorias cat ON cat.id = p.categoria_id
ORDER BY cat.nombre, p.nombre;

-- Ejercicio 2
SELECT dep.nombre AS departamento, e.nombre, e.apellido, e.puesto
FROM empleados e
JOIN departamentos dep ON dep.id = e.departamento_id
ORDER BY dep.nombre, e.apellido;

-- Ejercicio 3
SELECT e.nombre || ' ' || e.apellido AS vendedor,
       ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2) AS total
FROM ventas v
JOIN empleados e      ON e.id = v.empleado_id
JOIN detalle_ventas d ON d.venta_id = v.id
GROUP BY e.id, vendedor
ORDER BY total DESC;

-- Ejercicio 4
SELECT c.nombre, c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON v.cliente_id = c.id
WHERE v.id IS NULL;

-- Ejercicio 5
SELECT p.nombre, i.existencia, i.stock_minimo
FROM inventario i
JOIN productos p ON p.id = i.producto_id
WHERE i.sucursal = 'La Ceiba'
  AND i.existencia < i.stock_minimo;

-- Ejercicio 6
SELECT j.nombre || ' ' || j.apellido AS jefe, COUNT(e.id) AS a_cargo
FROM empleados j
JOIN empleados e ON e.jefe_id = j.id
GROUP BY j.id, jefe
ORDER BY a_cargo DESC;

-- Ejercicio 7
SELECT c.departamento,
       COUNT(DISTINCT v.id) AS ventas,
       ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2) AS total
FROM ventas v
JOIN clientes c       ON c.id = v.cliente_id
JOIN detalle_ventas d ON d.venta_id = v.id
GROUP BY c.departamento
ORDER BY total DESC;
