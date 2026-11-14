# 04. Funciones de agregación y GROUP BY

Hasta ahora cada fila del resultado era una fila de la tabla. Con las funciones de agregación muchas filas se resumen en una: el total vendido, el promedio de salarios, cuántos clientes hay por ciudad. Es lo que más piden en Informática Administrativa, porque es lo que piden los gerentes.

## Las cinco de siempre

| Función | Qué devuelve |
|---|---|
| `COUNT(*)` | Cuántas filas hay |
| `COUNT(columna)` | Cuántas filas tienen esa columna distinta de NULL |
| `COUNT(DISTINCT columna)` | Cuántos valores distintos hay |
| `SUM(columna)` | La suma |
| `AVG(columna)` | El promedio |
| `MIN(columna)`, `MAX(columna)` | El menor y el mayor |

```sql
SELECT COUNT(*)              AS total_clientes,
       COUNT(correo)         AS con_correo,
       COUNT(DISTINCT ciudad) AS ciudades
FROM clientes;
```

Fijate que `COUNT(*)` y `COUNT(correo)` dan distinto: la diferencia son los clientes sin correo.

## GROUP BY: un resumen por grupo

```sql
SELECT sucursal, COUNT(*) AS cantidad_ventas
FROM ventas
GROUP BY sucursal;
```

`GROUP BY` junta las filas que tienen el mismo valor en la columna y calcula la agregación para cada grupo. La regla de oro: todo lo que pongás en el `SELECT` tiene que estar en el `GROUP BY` o ir dentro de una función de agregación. SQLite a veces te deja romper esa regla y te devuelve un valor cualquiera. SQL Server y PostgreSQL te dan error. Mejor acostumbrarse a cumplirla.

## WHERE contra HAVING

1. `WHERE` filtra filas antes de agrupar.
2. `HAVING` filtra grupos después de agrupar, y por eso puede usar `SUM`, `COUNT` y compañía.

```sql
-- Clientes con 5 compras o más en el primer semestre
SELECT cliente_id, COUNT(*) AS compras
FROM ventas
WHERE fecha BETWEEN '2026-01-01' AND '2026-06-30'
GROUP BY cliente_id
HAVING COUNT(*) >= 5;
```

## Agrupar por mes

Como las fechas son texto `AAAA-MM-DD`, sacamos el mes con `strftime`:

```sql
SELECT strftime('%Y-%m', fecha) AS mes, COUNT(*) AS ventas
FROM ventas
GROUP BY mes
ORDER BY mes;
```

Otras útiles: `strftime('%Y', fecha)` da el año, `date(fecha, '+30 days')` suma días y `julianday(f2) - julianday(f1)` da los días entre dos fechas. En SQL Server se usan `YEAR()`, `MONTH()`, `DATEADD()` y `DATEDIFF()`. En MySQL `DATE_FORMAT()` y `DATEDIFF()`.

## Contar con condiciones

`CASE` dentro de `SUM` sirve para contar solo lo que cumple algo, sin hacer varias consultas:

```sql
SELECT sucursal,
       SUM(CASE WHEN metodo_pago = 'Efectivo' THEN 1 ELSE 0 END) AS en_efectivo,
       SUM(CASE WHEN metodo_pago = 'Crédito'  THEN 1 ELSE 0 END) AS al_credito
FROM ventas
GROUP BY sucursal;
```

## El orden en que el motor piensa

Escribimos `SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY ... LIMIT`, pero el motor lo procesa así:

1. `FROM`: qué tabla
2. `WHERE`: qué filas
3. `GROUP BY`: cómo se agrupan
4. `HAVING`: qué grupos quedan
5. `SELECT`: qué columnas se calculan
6. `ORDER BY`: en qué orden
7. `LIMIT`: cuántas

Por eso no podés usar en el `WHERE` un alias que inventaste en el `SELECT`: todavía no existe.

## Cuidado con los decimales

`AVG` y las divisiones pueden dar números con muchos decimales. Redondeá con `ROUND(x, 2)` cuando sean lempiras. Y si dividís dos enteros en SQLite, el resultado es entero: `7 / 2` da `3`. Para que dé `3.5` multiplicá por `1.0` o escribí `7.0 / 2`.
