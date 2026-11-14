# 07. INSERT, UPDATE y DELETE

Hasta aquí solo leímos. Ahora cambiamos datos. Antes de empezar, una cosa: si algo sale mal, corré otra vez `python datos/crear_bd.py` y la base vuelve a como estaba. Para eso existe. Rompé sin miedo.

## INSERT: agregar filas

```sql
INSERT INTO clientes (nombre, tipo, rtn, ciudad, departamento, telefono, correo, fecha_registro)
VALUES ('Panadería La Espiga', 'Empresa', '12019009998877', 'Comayagua', 'Comayagua',
        '2772-1100', NULL, '2026-07-01');
```

1. Nombrá siempre las columnas. Si mañana alguien agrega una columna a la tabla, tu `INSERT` sigue funcionando.
2. No pusimos `id`. Como es `INTEGER PRIMARY KEY`, SQLite le asigna el siguiente número solo.
3. Las columnas que no nombrás quedan con su valor por defecto (`DEFAULT`) o en NULL.

Varias filas de una vez:

```sql
INSERT INTO categorias (nombre) VALUES ('Redes'), ('Software');
```

Copiar filas desde otra consulta:

```sql
INSERT INTO inventario (producto_id, sucursal, existencia, stock_minimo)
SELECT id, 'Tegucigalpa', 0, 5 FROM productos WHERE categoria_id = 6;
```

## UPDATE: cambiar filas

```sql
UPDATE productos
SET precio = 4400
WHERE id = 15;
```

La regla que te va a salvar el trabajo algún día: **antes de un UPDATE o un DELETE, corré un SELECT con el mismo WHERE** y mirá qué filas salen. Un `UPDATE` sin `WHERE` cambia toda la tabla.

Se pueden cambiar varias columnas y usar cuentas:

```sql
-- Subir 5 % los precios de papelería
UPDATE productos
SET precio = ROUND(precio * 1.05, 2)
WHERE categoria_id = 3;
```

## DELETE: borrar filas

```sql
DELETE FROM clientes WHERE id = 21;
```

Si la fila tiene otras que dependen de ella (un cliente con ventas), la llave foránea no te deja borrarla. Eso es bueno: evita ventas huérfanas. En un sistema real casi nunca se borra un cliente, se marca como inactivo.

## RETURNING: ver lo que cambiaste

SQLite (3.35 o más nuevo) y PostgreSQL aceptan `RETURNING` para devolver las filas afectadas:

```sql
UPDATE productos SET activo = 0 WHERE id = 21 RETURNING id, nombre, activo;
```

En SQL Server lo parecido es `OUTPUT`.

## UPSERT: insertar o actualizar

A veces no sabés si la fila ya existe. Con `ON CONFLICT` le decís qué hacer si choca con una llave:

```sql
INSERT INTO inventario (producto_id, sucursal, existencia, stock_minimo)
VALUES (1, 'La Ceiba', 10, 3)
ON CONFLICT (producto_id, sucursal)
DO UPDATE SET existencia = existencia + excluded.existencia;
```

`excluded` son los valores que intentaste insertar. En MySQL se escribe `ON DUPLICATE KEY UPDATE` y en SQL Server se usa `MERGE`.

## Las llaves foráneas en SQLite

Por razones históricas, SQLite no revisa las llaves foráneas a menos que se lo pidás en cada conexión:

```sql
PRAGMA foreign_keys = ON;
```

`datos/correr.py` ya lo hace. En DB Browser for SQLite viene activado por defecto en las preferencias, pero revisalo si un `DELETE` te deja borrar algo que no debería.
