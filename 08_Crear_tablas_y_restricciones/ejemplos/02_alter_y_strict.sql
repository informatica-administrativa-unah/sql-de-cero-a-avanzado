-- Tema 08, ejemplo 2: ALTER TABLE, tablas STRICT y ON DELETE CASCADE.
-- Este archivo cambia la base. Para volver a empezar: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS asistencia;
DROP TABLE IF EXISTS capacitaciones;

-- STRICT hace que SQLite revise los tipos como lo haría SQL Server o PostgreSQL.
CREATE TABLE capacitaciones (
    id      INTEGER PRIMARY KEY,
    tema    TEXT NOT NULL,
    fecha   TEXT NOT NULL,
    horas   INTEGER NOT NULL CHECK (horas BETWEEN 1 AND 40)
) STRICT;

-- Si se borra una capacitación, se borra su lista de asistencia (CASCADE).
CREATE TABLE asistencia (
    capacitacion_id  INTEGER NOT NULL REFERENCES capacitaciones(id) ON DELETE CASCADE,
    empleado_id      INTEGER NOT NULL REFERENCES empleados(id),
    PRIMARY KEY (capacitacion_id, empleado_id)
) STRICT;

INSERT INTO capacitaciones (tema, fecha, horas)
VALUES ('Excel para reportes de ventas', '2026-07-10', 8),
       ('Atención al cliente', '2026-07-17', 4);

INSERT INTO asistencia (capacitacion_id, empleado_id)
VALUES (1, 5), (1, 6), (1, 8), (2, 9), (2, 11);

SELECT c.tema, e.nombre, e.apellido
FROM asistencia a
JOIN capacitaciones c ON c.id = a.capacitacion_id
JOIN empleados e      ON e.id = a.empleado_id
ORDER BY c.tema;

-- Con STRICT esto daría error, porque 'ocho' no es un entero:
-- INSERT INTO capacitaciones (tema, fecha, horas) VALUES ('Prueba', '2026-07-20', 'ocho');

-- ALTER TABLE: agregar y renombrar columnas.
ALTER TABLE capacitaciones ADD COLUMN instructor TEXT;
ALTER TABLE capacitaciones RENAME COLUMN horas TO duracion_horas;
UPDATE capacitaciones SET instructor = 'Elvin Paz' WHERE id = 2;
SELECT * FROM capacitaciones;

-- CASCADE: al borrar la capacitación 2, su asistencia se va con ella.
DELETE FROM capacitaciones WHERE id = 2;
SELECT * FROM asistencia;
