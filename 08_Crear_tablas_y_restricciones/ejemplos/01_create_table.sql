-- Tema 08, ejemplo 1: crear tablas con restricciones.
-- Este archivo cambia la base. Para volver a empezar: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS compras;
DROP TABLE IF EXISTS proveedores;

CREATE TABLE proveedores (
    id        INTEGER PRIMARY KEY,
    nombre    TEXT NOT NULL,
    rtn       TEXT UNIQUE,
    ciudad    TEXT NOT NULL,
    telefono  TEXT,
    activo    INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1))
);

CREATE TABLE compras (
    id            INTEGER PRIMARY KEY,
    proveedor_id  INTEGER NOT NULL REFERENCES proveedores(id) ON DELETE RESTRICT,
    fecha         TEXT NOT NULL,
    total         REAL NOT NULL CHECK (total > 0)
);

INSERT INTO proveedores (nombre, rtn, ciudad, telefono)
VALUES ('Importadora Tecnológica del Norte', '05019001112223', 'San Pedro Sula', '2550-1234'),
       ('Papelera Centroamericana', '08019003334445', 'Tegucigalpa', '2231-9876');

INSERT INTO compras (proveedor_id, fecha, total)
VALUES (1, '2026-06-15', 185000.00),
       (2, '2026-06-20', 12450.50);

SELECT p.nombre, c.fecha, c.total
FROM compras c
JOIN proveedores p ON p.id = c.proveedor_id;

-- Cada línea de abajo rompe una restricción. Quitale el "--" a una por una para ver el error.
-- INSERT INTO proveedores (nombre, ciudad) VALUES (NULL, 'Tela');              -- NOT NULL
-- INSERT INTO proveedores (nombre, rtn, ciudad) VALUES ('Otro', '05019001112223', 'Tela'); -- UNIQUE
-- INSERT INTO compras (proveedor_id, fecha, total) VALUES (1, '2026-06-30', -50);  -- CHECK
-- INSERT INTO compras (proveedor_id, fecha, total) VALUES (99, '2026-06-30', 50);  -- FOREIGN KEY
-- DELETE FROM proveedores WHERE id = 1;                                         -- ON DELETE RESTRICT
