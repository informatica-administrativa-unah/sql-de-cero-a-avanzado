# 08. Crear tablas y restricciones

Aquí pasamos del lado del que diseña la base. Una tabla bien hecha se defiende sola: no deja entrar un precio negativo, un cliente sin nombre ni una venta de un producto que no existe. Ese trabajo lo hacen las restricciones.

## CREATE TABLE

```sql
CREATE TABLE proveedores (
    id        INTEGER PRIMARY KEY,
    nombre    TEXT NOT NULL,
    rtn       TEXT UNIQUE,
    ciudad    TEXT NOT NULL,
    telefono  TEXT,
    activo    INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1))
);
```

## Tipos de datos en SQLite

SQLite tiene pocos tipos: `INTEGER`, `REAL` (decimales), `TEXT` y `BLOB` (archivos o bytes). No tiene un tipo fecha ni un tipo booleano: las fechas van como `TEXT` con formato `AAAA-MM-DD` y los sí o no como `INTEGER` 0 o 1.

SQLite también es flexible con los tipos: si declarás una columna `INTEGER` y le metés texto, muchas veces lo acepta. Si querés que sea estricto como los otros motores, agregá `STRICT` al final del `CREATE TABLE` (desde la versión 3.37).

En otros motores vas a ver `VARCHAR(100)`, `DECIMAL(10,2)` para dinero, `DATE`, `DATETIME` y `BOOLEAN`. Para montos en lempiras, en SQL Server o MySQL usá `DECIMAL`, no `FLOAT`, porque `FLOAT` redondea raro con centavos.

## Las restricciones

| Restricción | Qué impide |
|---|---|
| `PRIMARY KEY` | Que dos filas tengan la misma llave |
| `NOT NULL` | Que la columna quede vacía |
| `UNIQUE` | Que se repita el valor (por ejemplo un RTN) |
| `CHECK (condición)` | Valores que no cumplen la condición, como un precio negativo |
| `DEFAULT valor` | No impide nada: pone ese valor si no mandás otro |
| `REFERENCES tabla(col)` | Que apunte a una fila que no existe (llave foránea) |

Una llave primaria puede tener varias columnas, como `inventario` que usa `(producto_id, sucursal)`.

## Llaves foráneas y qué pasa al borrar

```sql
CREATE TABLE compras (
    id            INTEGER PRIMARY KEY,
    proveedor_id  INTEGER NOT NULL REFERENCES proveedores(id) ON DELETE RESTRICT,
    fecha         TEXT NOT NULL,
    total         REAL NOT NULL CHECK (total > 0)
);
```

`ON DELETE` decide qué pasa con las compras si borran al proveedor:

1. `RESTRICT` o `NO ACTION`: no te deja borrar al proveedor mientras tenga compras.
2. `CASCADE`: borra también sus compras. Útil para el detalle de una factura, peligroso para casi todo lo demás.
3. `SET NULL`: deja la compra con `proveedor_id` en NULL.

Acordate que en SQLite las llaves foráneas solo se revisan con `PRAGMA foreign_keys = ON;`.

## Cambiar una tabla que ya existe

```sql
ALTER TABLE proveedores ADD COLUMN correo TEXT;
ALTER TABLE proveedores RENAME COLUMN telefono TO telefono_oficina;
ALTER TABLE proveedores RENAME TO proveedores_nacionales;
```

SQLite tiene un `ALTER TABLE` limitado. Para cambiar el tipo de una columna o agregarle una restricción hay que crear una tabla nueva, copiar los datos y borrar la vieja. En SQL Server, MySQL y PostgreSQL existe `ALTER COLUMN` o `MODIFY`.

## Borrar tablas

```sql
DROP TABLE IF EXISTS compras;
```

`IF EXISTS` evita el error cuando la tabla no existe. No hay papelera de reciclaje: lo que se borra con `DROP` se fue.

## Diseñar antes de escribir

Antes del `CREATE TABLE`, contestá en papel:

1. ¿Qué identifica a cada fila?
2. ¿Qué columnas nunca pueden faltar?
3. ¿Qué valores no se pueden repetir?
4. ¿Con qué otras tablas se relaciona, y qué pasa si se borra la otra?

Si te sirve, dibujalo en un diagrama entidad relación. En la carpeta de recursos de la organización hay herramientas gratis para eso.
