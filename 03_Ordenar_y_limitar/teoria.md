# 03. Ordenar y limitar

Un reporte sin orden es una lista que nadie lee. Aquí vemos `ORDER BY`, `LIMIT` y `OFFSET`.

## ORDER BY

```sql
SELECT nombre, precio
FROM productos
ORDER BY precio DESC;
```

`ASC` es de menor a mayor, y es lo que pasa si no ponés nada. `DESC` es de mayor a menor.

Podés ordenar por varias columnas. La segunda solo desempata a la primera:

```sql
SELECT sucursal, apellido, nombre
FROM empleados
ORDER BY sucursal, apellido;
```

También podés ordenar por un alias o por una cuenta:

```sql
SELECT nombre, precio - costo AS ganancia
FROM productos
ORDER BY ganancia DESC;
```

## Fechas guardadas como texto

SQLite no tiene un tipo fecha de verdad. Guardamos las fechas como texto con formato `AAAA-MM-DD` (año, mes, día). Ese formato tiene una ventaja: ordenado como texto queda ordenado como fecha. Si alguien las guarda como `14/11/2026`, ordenar se vuelve un problema. En cualquier sistema que diseñés, usá ese formato.

## Dónde quedan los NULL

En SQLite los NULL salen primero cuando ordenás con `ASC` y de último con `DESC`. Si querés controlarlo, usá `NULLS FIRST` o `NULLS LAST`:

```sql
SELECT nombre, correo FROM clientes ORDER BY correo NULLS LAST;
```

## LIMIT y OFFSET

`LIMIT` corta el resultado a cierta cantidad de filas. Sirve para "los 5 más caros", "la última venta" y cosas así:

```sql
SELECT nombre, precio
FROM productos
ORDER BY precio DESC
LIMIT 5;
```

`OFFSET` se salta filas. Con los dos juntos se hace paginación, como cuando una página web te muestra resultados de 10 en 10:

```sql
-- Página 2, de 5 en 5
SELECT id, nombre FROM clientes ORDER BY id LIMIT 5 OFFSET 5;
```

`LIMIT` sin `ORDER BY` te da filas en un orden que nadie promete. Siempre van juntos.

## En otros motores

| Motor | Cómo se escribe "los primeros 5" |
|---|---|
| SQLite, MySQL, PostgreSQL | `... ORDER BY precio DESC LIMIT 5` |
| SQL Server | `SELECT TOP 5 ... ORDER BY precio DESC` |
| Estándar SQL (Oracle, PostgreSQL, SQL Server 2012 o más nuevo) | `... ORDER BY precio DESC FETCH FIRST 5 ROWS ONLY` |
