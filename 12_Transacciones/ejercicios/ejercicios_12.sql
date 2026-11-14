-- Tema 12. Ejercicios
-- Estos ejercicios cambian la base. Antes de empezar corré: python datos/crear_bd.py
-- Correlos con: python datos/correr.py 12_Transacciones/ejercicios/ejercicios_12.sql

PRAGMA foreign_keys = ON;

-- Ejercicio 1
-- Traslado de bodega: pasá 3 resmas de papel (producto 11) de Tegucigalpa a La Ceiba.
-- Las dos actualizaciones tienen que ir en la misma transacción.
-- Mostrá las dos filas antes y después.

-- Resultado esperado: 2 filas, con las columnas producto_id, sucursal, existencia.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 2
-- Anulación de una venta: borrá la venta 64 con su detalle y devolvé al inventario
-- de su sucursal las unidades que se habían vendido. Todo en una transacción.
-- Pista: primero el UPDATE del inventario (necesita el detalle), después los DELETE.

-- Resultado esperado: 1 fila, con las columnas ventas_restantes.
-- La base tiene que quedar como la deja la solución.

-- Tu respuesta:


-- Ejercicio 3
-- Abrí una transacción, borrá todos los clientes que no tienen ventas, revisá con un SELECT
-- cuántos quedan y deshacé todo con ROLLBACK. Comprobá que siguen siendo 20.

-- Resultado esperado: 1 fila, con las columnas clientes_despues_del_rollback.

-- Tu respuesta:


-- Ejercicio 4
-- Explicá en un comentario qué pasaría con la base si en el ejercicio 2 el programa
-- se cae después de los DELETE pero antes del COMMIT.

-- Revisión automática: no, este se responde en un comentario.

-- Tu respuesta:

