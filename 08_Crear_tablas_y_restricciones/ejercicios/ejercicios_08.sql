-- Tema 08. Ejercicios
-- Estos ejercicios cambian la base. Antes de empezar corré: python datos/crear_bd.py

PRAGMA foreign_keys = ON;

-- Ejercicio 1
-- Creá la tabla sucursales con: id (llave primaria), nombre (obligatorio y sin repetirse),
-- direccion (obligatoria), telefono (opcional) y fecha_apertura (obligatoria).
-- Insertá las tres sucursales de la empresa con datos inventados.

-- Resultado esperado: 3 filas, con las columnas id, nombre, direccion, telefono, fecha_apertura.
-- Se revisan las tablas, sus columnas y cuántas filas quedan; los datos los inventás vos.

-- Tu respuesta:


-- Ejercicio 2
-- Creá la tabla devoluciones para registrar productos que los clientes devuelven:
--   id, venta_id (llave foránea a ventas), producto_id (llave foránea a productos),
--   cantidad (mayor que cero), motivo (obligatorio, solo puede ser 'Dañado', 'Equivocado' o 'Garantía'),
--   fecha (obligatoria).
-- Registrá una devolución de 1 unidad del primer producto de la venta 1, por garantía.

-- Resultado esperado: 1 fila, con las columnas id, venta_id, producto_id, cantidad, motivo, fecha, nombre.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 3
-- Agregale a la tabla clientes una columna limite_credito (REAL) con valor por defecto 0.
-- Después poné un límite de 50000 lempiras a todas las empresas.

-- Resultado esperado: 20 filas en ese orden, con las columnas nombre, tipo, limite_credito.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 4
-- Escribí (comentado) un INSERT en devoluciones que viole cada restricción que pusiste
-- en el ejercicio 2, y anotá qué error da cada uno.

-- Revisión automática: no, este se responde en un comentario.

-- Tu respuesta:

