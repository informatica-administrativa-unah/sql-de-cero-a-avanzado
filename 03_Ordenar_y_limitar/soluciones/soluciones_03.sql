-- Tema 03. Soluciones

-- Ejercicio 1
SELECT nombre, apellido, salario_mensual
FROM empleados
ORDER BY salario_mensual DESC
LIMIT 3;

-- Ejercicio 2
SELECT departamento, nombre
FROM clientes
ORDER BY departamento, nombre;

-- Ejercicio 3
SELECT id, fecha, sucursal
FROM ventas
ORDER BY fecha, id
LIMIT 1;

-- Ejercicio 4
SELECT nombre, ROUND((precio - costo) * 100.0 / precio, 1) AS margen_pct
FROM productos
ORDER BY margen_pct DESC
LIMIT 5;

-- Ejercicio 5
SELECT nombre, apellido, fecha_ingreso
FROM empleados
WHERE sucursal = 'Tegucigalpa'
ORDER BY fecha_ingreso DESC
LIMIT 1;

-- Ejercicio 6
-- Página 3 de 4 en 4: nos saltamos las primeras 8 filas.
SELECT id, nombre
FROM productos
ORDER BY nombre
LIMIT 4 OFFSET 8;
