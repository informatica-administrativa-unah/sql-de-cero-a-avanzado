# 02. SELECT y WHERE

`SELECT` elige columnas. `WHERE` elige filas. Con esas dos ya podés contestar la mitad de las preguntas que te va a hacer un jefe.

Antes de empezar, hacé las tres preguntas de [Antes](quiz.md#antes-de-empezar) del quiz del tema; al terminar, las cinco de [Después](quiz.md#al-terminar).

## Elegir columnas

```sql
SELECT nombre, precio
FROM productos;
```

El orden en que escribís las columnas es el orden en que salen. `SELECT *` trae todas. Sirve para explorar, pero en un reporte de verdad conviene nombrar las columnas.

## Alias y columnas calculadas

Podés hacer cuentas y ponerle nombre al resultado con `AS`:

```sql
SELECT nombre,
       precio,
       costo,
       precio - costo AS ganancia_por_unidad
FROM productos;
```

Algunas funciones que se usan todo el tiempo:

| Función | Qué hace | Ejemplo |
|---|---|---|
| `ROUND(x, 2)` | Redondea a 2 decimales | `ROUND(precio * 1.15, 2)` |
| `UPPER(t)`, `LOWER(t)` | Mayúsculas, minúsculas | `UPPER(ciudad)` |
| `LENGTH(t)` | Largo del texto | `LENGTH(rtn)` |
| `SUBSTR(t, inicio, largo)` | Pedazo de texto | `SUBSTR(rtn, 1, 4)` |
| `t1 \|\| t2` | Junta textos | `nombre \|\| ' ' \|\| apellido` |
| `COALESCE(a, b)` | Devuelve `a`, y si es NULL devuelve `b` | `COALESCE(correo, 'sin correo')` |

En SQL Server el texto se junta con `+` o con `CONCAT()`. En MySQL con `CONCAT()`.

## Quitar repetidos con DISTINCT

```sql
SELECT DISTINCT ciudad FROM clientes;
```

## Filtrar con WHERE

| Operador | Ejemplo |
|---|---|
| `=`, `<>` | `sucursal = 'La Ceiba'` |
| `<`, `>`, `<=`, `>=` | `precio >= 5000` |
| `BETWEEN a AND b` | `precio BETWEEN 200 AND 600` (incluye los extremos) |
| `IN (...)` | `ciudad IN ('Tela', 'La Ceiba')` |
| `LIKE` | `nombre LIKE 'Laptop%'` |
| `IS NULL`, `IS NOT NULL` | `correo IS NULL` |

En `LIKE`, el `%` significa "cualquier cantidad de caracteres" y el `_` "exactamente un carácter". En SQLite, `LIKE` no distingue mayúsculas de minúsculas en letras sin tilde, pero `'á'` y `'a'` sí son distintas.

Las condiciones se combinan con `AND`, `OR` y `NOT`. Cuando mezclás `AND` y `OR`, poné paréntesis. Sin paréntesis, `AND` se evalúa primero y el resultado casi nunca es el que querías:

```sql
-- Computadoras o accesorios que cuesten más de 3000
SELECT nombre, precio
FROM productos
WHERE (categoria_id = 1 OR categoria_id = 2)
  AND precio > 3000;
```

## NULL no es cero ni texto vacío

NULL significa "no sabemos". Por eso `correo = NULL` nunca da verdadero, ni siquiera cuando el correo está vacío. Siempre se pregunta con `IS NULL`. Si te trabás con un filtro que no devuelve nada y debería, revisá esto primero.

## CASE: un "si pasa esto, entonces aquello"

```sql
SELECT nombre, precio,
       CASE
           WHEN precio >= 10000 THEN 'Alto'
           WHEN precio >= 1000  THEN 'Medio'
           ELSE 'Bajo'
       END AS rango_precio
FROM productos;
```

`CASE` revisa las condiciones en orden y se queda con la primera que se cumple.
