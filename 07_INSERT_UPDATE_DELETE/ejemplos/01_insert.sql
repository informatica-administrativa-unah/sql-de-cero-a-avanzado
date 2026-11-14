-- Tema 07, ejemplo 1: INSERT.
-- Este archivo cambia la base. Para volver a empezar: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

-- Un cliente nuevo. No ponemos id: SQLite asigna el siguiente.
INSERT INTO clientes (nombre, tipo, rtn, ciudad, departamento, telefono, correo, fecha_registro)
VALUES ('Panadería La Espiga', 'Empresa', '12019009998877', 'Comayagua', 'Comayagua',
        '2772-1100', NULL, '2026-07-01');

SELECT * FROM clientes WHERE nombre = 'Panadería La Espiga';

-- Dos categorías en un solo INSERT.
INSERT INTO categorias (nombre) VALUES ('Redes'), ('Software');

-- Un producto nuevo en la categoría Redes, y devolvemos lo que se insertó.
INSERT INTO productos (nombre, categoria_id, precio, costo)
VALUES ('Router inalámbrico doble banda',
        (SELECT id FROM categorias WHERE nombre = 'Redes'),
        1450, 980)
RETURNING id, nombre, precio, activo;

-- INSERT desde un SELECT: el producto nuevo entra al inventario de las tres sucursales con 0 unidades.
INSERT INTO inventario (producto_id, sucursal, existencia, stock_minimo)
SELECT p.id, s.sucursal, 0, 5
FROM productos p
CROSS JOIN (SELECT DISTINCT sucursal FROM inventario) s
WHERE p.nombre = 'Router inalámbrico doble banda';

SELECT * FROM inventario
WHERE producto_id = (SELECT id FROM productos WHERE nombre = 'Router inalámbrico doble banda');
