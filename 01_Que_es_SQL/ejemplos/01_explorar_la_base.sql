-- Tema 01, ejemplo 1: conocer la base antes de consultarla.

-- Qué tablas hay. sqlite_master es una tabla interna donde SQLite anota todo lo que existe.
SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;

-- Qué columnas tiene la tabla clientes y de qué tipo es cada una.
PRAGMA table_info(clientes);

-- Ver la tabla completa. El asterisco significa "todas las columnas".
SELECT * FROM clientes;
