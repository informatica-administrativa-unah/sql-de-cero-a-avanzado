-- Tema 02, ejemplo 1: elegir columnas, alias y cálculos.

-- Nombre y precio de cada producto.
SELECT nombre, precio
FROM productos;

-- Ganancia por unidad y margen en porcentaje.
SELECT nombre,
       precio,
       costo,
       precio - costo AS ganancia_por_unidad,
       ROUND((precio - costo) * 100.0 / precio, 1) AS margen_pct
FROM productos;

-- Precio con 15 % de ISV (impuesto sobre ventas), redondeado a centavos.
SELECT nombre, precio, ROUND(precio * 1.15, 2) AS precio_con_isv
FROM productos;

-- Nombre completo de cada empleado en una sola columna.
SELECT nombre || ' ' || apellido AS empleado, puesto
FROM empleados;

-- Ciudades donde tenemos clientes, sin repetir.
SELECT DISTINCT ciudad
FROM clientes;

-- Clientes sin correo: mostramos un texto en vez de NULL.
SELECT nombre, COALESCE(correo, 'sin correo') AS correo
FROM clientes;
