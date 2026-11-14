-- Tema 08. Soluciones
-- Corrélas sobre una base recién creada: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

-- Ejercicio 1
-- revisar: estructura (los datos de las sucursales son inventados, se revisan las columnas y las filas)
DROP TABLE IF EXISTS sucursales;

CREATE TABLE sucursales (
    id              INTEGER PRIMARY KEY,
    nombre          TEXT NOT NULL UNIQUE,
    direccion       TEXT NOT NULL,
    telefono        TEXT,
    fecha_apertura  TEXT NOT NULL
);

INSERT INTO sucursales (nombre, direccion, telefono, fecha_apertura)
VALUES ('Tegucigalpa', 'Colonia Palmira, avenida principal, local 4', '2232-0000', '2018-02-01'),
       ('San Pedro Sula', 'Barrio Guamilito, 6 calle', '2553-0000', '2020-06-01'),
       ('La Ceiba', 'Avenida San Isidro, frente al parque', '2443-0000', '2021-01-11');

SELECT * FROM sucursales;

-- Ejercicio 2
DROP TABLE IF EXISTS devoluciones;

CREATE TABLE devoluciones (
    id           INTEGER PRIMARY KEY,
    venta_id     INTEGER NOT NULL REFERENCES ventas(id),
    producto_id  INTEGER NOT NULL REFERENCES productos(id),
    cantidad     INTEGER NOT NULL CHECK (cantidad > 0),
    motivo       TEXT NOT NULL CHECK (motivo IN ('Dañado', 'Equivocado', 'Garantía')),
    fecha        TEXT NOT NULL
);

INSERT INTO devoluciones (venta_id, producto_id, cantidad, motivo, fecha)
VALUES (1,
        (SELECT producto_id FROM detalle_ventas WHERE venta_id = 1 ORDER BY id LIMIT 1),
        1, 'Garantía', '2026-07-05');

SELECT d.*, p.nombre FROM devoluciones d JOIN productos p ON p.id = d.producto_id;

-- Ejercicio 3
ALTER TABLE clientes ADD COLUMN limite_credito REAL NOT NULL DEFAULT 0;

UPDATE clientes SET limite_credito = 50000 WHERE tipo = 'Empresa';

SELECT nombre, tipo, limite_credito FROM clientes ORDER BY limite_credito DESC, nombre;

-- Ejercicio 4
-- INSERT INTO devoluciones (venta_id, producto_id, cantidad, motivo, fecha) VALUES (999, 1, 1, 'Dañado', '2026-07-05');
--   FOREIGN KEY constraint failed (no existe la venta 999)
-- INSERT INTO devoluciones (venta_id, producto_id, cantidad, motivo, fecha) VALUES (1, 1, 0, 'Dañado', '2026-07-05');
--   CHECK constraint failed: cantidad > 0
-- INSERT INTO devoluciones (venta_id, producto_id, cantidad, motivo, fecha) VALUES (1, 1, 1, 'No me gustó', '2026-07-05');
--   CHECK constraint failed: motivo IN (...)
-- INSERT INTO devoluciones (venta_id, producto_id, cantidad, motivo) VALUES (1, 1, 1, 'Dañado');
--   NOT NULL constraint failed: devoluciones.fecha
