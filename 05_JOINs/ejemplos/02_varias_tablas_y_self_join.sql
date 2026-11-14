-- Tema 05, ejemplo 2: varias tablas, self join y CROSS JOIN.

-- Ventas por categoría en lempiras.
SELECT cat.nombre AS categoria,
       ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2) AS total_vendido
FROM detalle_ventas d
JOIN productos p    ON p.id = d.producto_id
JOIN categorias cat ON cat.id = p.categoria_id
GROUP BY cat.nombre
ORDER BY total_vendido DESC;

-- Qué compró cada cliente: cliente, fecha, producto y cantidad.
SELECT c.nombre AS cliente, v.fecha, p.nombre AS producto, d.cantidad
FROM ventas v
JOIN clientes c       ON c.id = v.cliente_id
JOIN detalle_ventas d ON d.venta_id = v.id
JOIN productos p      ON p.id = d.producto_id
WHERE c.nombre = 'Hotel Brisas del Caribe';

-- Cada empleado con el nombre de su jefe (self join).
SELECT e.nombre || ' ' || e.apellido AS empleado,
       e.puesto,
       COALESCE(j.nombre || ' ' || j.apellido, 'Sin jefe') AS jefe
FROM empleados e
LEFT JOIN empleados j ON j.id = e.jefe_id
ORDER BY e.id;

-- Ventas contadas bien después de un JOIN: COUNT(DISTINCT) para no contar líneas.
SELECT v.sucursal,
       COUNT(*)           AS lineas_de_detalle,
       COUNT(DISTINCT v.id) AS ventas
FROM ventas v
JOIN detalle_ventas d ON d.venta_id = v.id
GROUP BY v.sucursal;

-- CROSS JOIN: todas las combinaciones de categoría y sucursal (base para un reporte).
SELECT cat.nombre AS categoria, s.sucursal
FROM categorias cat
CROSS JOIN (SELECT DISTINCT sucursal FROM inventario) s
ORDER BY cat.nombre, s.sucursal;
