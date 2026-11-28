-- Tema 03, ejemplo 1: ordenar.

-- Productos del más caro al más barato.
SELECT nombre, precio
FROM productos
ORDER BY precio DESC;

-- Empleados por sucursal y, dentro de cada sucursal, por salario de mayor a menor.
SELECT sucursal, nombre, apellido, salario_mensual
FROM empleados
ORDER BY sucursal, salario_mensual DESC;

-- Ordenar por un alias calculado: productos que más dejan por unidad.
SELECT nombre, precio - costo AS ganancia
FROM productos
ORDER BY ganancia DESC;

-- Clientes por fecha de registro, los más nuevos primero.
SELECT nombre, fecha_registro
FROM clientes
ORDER BY fecha_registro DESC;

-- Los clientes sin correo al final.
SELECT nombre, correo
FROM clientes
ORDER BY correo NULLS LAST;
