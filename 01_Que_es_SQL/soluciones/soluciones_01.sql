-- Tema 01. Soluciones

-- Ejercicio 1
SELECT * FROM empleados;

-- Ejercicio 2
PRAGMA table_info(productos);
-- La llave primaria es id.

-- Ejercicio 3
PRAGMA table_info(inventario);
-- La llave primaria es compuesta: producto_id y sucursal juntas (pk = 1 y pk = 2).
-- Un mismo producto aparece una vez por sucursal, nunca dos veces en la misma.

-- Ejercicio 4
SELECT * FROM categorias;
SELECT id, nombre, categoria_id FROM productos WHERE id = 15;
-- El producto 15 es la silla ergonómica, categoria_id 4: Mobiliario.
