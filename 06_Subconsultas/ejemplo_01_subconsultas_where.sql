-- Tema 06, ejemplo 1: subconsultas en el WHERE.

-- Productos más caros que el precio promedio.
SELECT nombre, precio
FROM productos
WHERE precio > (SELECT AVG(precio) FROM productos)
ORDER BY precio DESC;

-- Clientes que han comprado al crédito alguna vez.
SELECT nombre, tipo
FROM clientes
WHERE id IN (SELECT cliente_id FROM ventas WHERE metodo_pago = 'Crédito');

-- Productos que nunca se han vendido, con NOT EXISTS.
SELECT nombre
FROM productos p
WHERE NOT EXISTS (
    SELECT 1 FROM detalle_ventas d WHERE d.producto_id = p.id
);

-- Empleados que ganan más que el promedio de su departamento (correlacionada).
SELECT e.nombre, e.apellido, e.puesto, e.salario_mensual
FROM empleados e
WHERE e.salario_mensual > (
    SELECT AVG(e2.salario_mensual)
    FROM empleados e2
    WHERE e2.departamento_id = e.departamento_id
);
