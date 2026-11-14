-- Tema 02, ejemplo 2: filtrar filas con WHERE.

-- Empleados de la sucursal de San Pedro Sula.
SELECT nombre, apellido, puesto
FROM empleados
WHERE sucursal = 'San Pedro Sula';

-- Productos entre 200 y 600 lempiras (incluye 200 y 600).
SELECT nombre, precio
FROM productos
WHERE precio BETWEEN 200 AND 600;

-- Clientes de la costa norte.
SELECT nombre, ciudad
FROM clientes
WHERE ciudad IN ('La Ceiba', 'Tela', 'San Pedro Sula', 'Choloma');

-- Todo lo que sea laptop.
SELECT nombre, precio
FROM productos
WHERE nombre LIKE 'Laptop%';

-- Clientes que no dejaron correo. Ojo: IS NULL, no = NULL.
SELECT nombre, telefono
FROM clientes
WHERE correo IS NULL;

-- Ventas pagadas al crédito en el primer trimestre.
SELECT id, cliente_id, fecha, sucursal
FROM ventas
WHERE metodo_pago = 'Crédito'
  AND fecha BETWEEN '2026-01-01' AND '2026-03-31';

-- Clasificar productos por rango de precio.
SELECT nombre, precio,
       CASE
           WHEN precio >= 10000 THEN 'Alto'
           WHEN precio >= 1000  THEN 'Medio'
           ELSE 'Bajo'
       END AS rango_precio
FROM productos;
