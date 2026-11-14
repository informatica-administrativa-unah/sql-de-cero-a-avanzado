-- Tema 03, ejemplo 2: limitar y paginar.

-- Los 5 productos más caros.
SELECT nombre, precio
FROM productos
ORDER BY precio DESC
LIMIT 5;

-- La venta más reciente. El id desempata si hay dos ventas el mismo día.
SELECT id, fecha, sucursal
FROM ventas
ORDER BY fecha DESC, id DESC
LIMIT 1;

-- Clientes de 5 en 5: página 1 y página 2.
SELECT id, nombre FROM clientes ORDER BY id LIMIT 5 OFFSET 0;
SELECT id, nombre FROM clientes ORDER BY id LIMIT 5 OFFSET 5;
