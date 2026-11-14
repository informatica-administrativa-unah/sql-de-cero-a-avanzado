-- Tema 05, ejemplo 1: INNER JOIN y LEFT JOIN.

-- Cada venta con el nombre del cliente y del vendedor.
SELECT v.id, v.fecha, c.nombre AS cliente, e.nombre || ' ' || e.apellido AS vendedor
FROM ventas v
INNER JOIN clientes c  ON c.id = v.cliente_id
INNER JOIN empleados e ON e.id = v.empleado_id
ORDER BY v.fecha
LIMIT 10;

-- Todos los clientes con su cantidad de compras, aunque sea cero.
SELECT c.nombre, COUNT(v.id) AS compras
FROM clientes c
LEFT JOIN ventas v ON v.cliente_id = c.id
GROUP BY c.id, c.nombre
ORDER BY compras;

-- Productos que nunca se han vendido.
SELECT p.nombre, p.activo
FROM productos p
LEFT JOIN detalle_ventas d ON d.producto_id = p.id
WHERE d.id IS NULL;

-- Departamentos con su cantidad de empleados. Mercadeo existe pero está vacío.
SELECT dep.nombre, COUNT(e.id) AS empleados
FROM departamentos dep
LEFT JOIN empleados e ON e.departamento_id = dep.id
GROUP BY dep.id, dep.nombre
ORDER BY empleados DESC;
