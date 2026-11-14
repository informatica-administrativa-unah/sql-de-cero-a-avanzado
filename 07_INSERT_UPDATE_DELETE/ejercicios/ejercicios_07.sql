-- Tema 07. Ejercicios
-- Estos ejercicios cambian la base. Antes de empezar corré: python datos/crear_bd.py
-- Hacelos en orden, porque algunos dependen del anterior.

PRAGMA foreign_keys = ON;

-- Ejercicio 1
-- Registrá a la clienta 'Keila Rodríguez', persona, de Puerto Cortés (departamento Cortés),
-- teléfono '9455-6611', correo 'keila.rodriguez@correo.hn', sin RTN, registrada el 2026-07-03.
-- Después mostrá su fila.

-- Resultado esperado: 1 fila, con las columnas id, nombre, tipo, rtn, ciudad, departamento, telefono, correo, fecha_registro.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 2
-- Keila compra hoy (2026-07-03) en San Pedro Sula, la atiende Yessenia Pineda (empleado 9),
-- paga con tarjeta. Registrá la venta y dos líneas de detalle:
--   2 memorias USB 64 GB (producto 7) y 1 mouse óptico USB (producto 6), al precio de lista.
-- Pista: last_insert_rowid() devuelve el id de lo último que insertaste.

-- Resultado esperado: 2 filas, con las columnas id, fecha, producto_id, cantidad, precio_unitario.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 3
-- Rebajá del inventario de San Pedro Sula las unidades que se vendieron en el ejercicio 2.

-- Resultado esperado: 2 filas, con las columnas producto_id, sucursal, existencia, stock_minimo.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 4
-- Aumento de salario: los empleados con más de 5 años en la empresa al 2026-07-01
-- reciben 8 % más. Primero el SELECT, después el UPDATE.

-- Resultado esperado: 8 filas, con las columnas nombre, apellido, salario_mensual.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 5
-- Agregá la categoría 'Software', que todavía no tiene productos.
-- Después borrá todas las categorías que no tienen ningún producto, con NOT EXISTS,
-- y mostrá lo que borraste con RETURNING.

-- Resultado esperado: 1 fila, con las columnas id, nombre.

-- Tu respuesta:

