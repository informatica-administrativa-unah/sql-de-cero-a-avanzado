# 05. JOINs

En el tema 01 seguimos una relación a mano: buscamos el `cliente_id` de una venta y después fuimos a la tabla de clientes. `JOIN` hace eso en una sola consulta. Es el tema donde más gente se traba, así que andá despacio y corré cada ejemplo.

Antes de empezar, hacé las tres preguntas de [Antes](quiz.md#antes-de-empezar) del quiz del tema; al terminar, las cinco de [Después](quiz.md#al-terminar).

## INNER JOIN

Junta las filas de dos tablas cuando se cumple una condición, casi siempre "la llave foránea de una es igual a la llave primaria de la otra":

```sql
SELECT v.id, v.fecha, c.nombre AS cliente
FROM ventas v
INNER JOIN clientes c ON c.id = v.cliente_id;
```

`v` y `c` son alias de tabla. Ahorran escritura y dejan claro de qué tabla sale cada columna. Cuando dos tablas tienen una columna con el mismo nombre (aquí las dos tienen `id`), el alias es obligatorio.

`INNER JOIN` solo devuelve filas que tienen pareja en las dos tablas. Un cliente sin ventas no aparece. Escribir solo `JOIN` es lo mismo que `INNER JOIN`.

## LEFT JOIN

Devuelve todas las filas de la tabla de la izquierda, tengan o no pareja. Donde no hay pareja, las columnas de la derecha salen en NULL:

```sql
SELECT c.nombre, v.id AS venta
FROM clientes c
LEFT JOIN ventas v ON v.cliente_id = c.id;
```

Iris Carranza se registró en mayo y todavía no compra: con `LEFT JOIN` aparece con `venta` en NULL. Con `INNER JOIN` desaparece.

## Encontrar lo que no tiene pareja

Es un truco que se usa muchísimo: `LEFT JOIN` y después quedarse con los NULL.

```sql
-- Productos que nunca se han vendido
SELECT p.nombre
FROM productos p
LEFT JOIN detalle_ventas d ON d.producto_id = p.id
WHERE d.id IS NULL;
```

## Varias tablas a la vez

Los JOIN se encadenan. Para saber qué productos compró cada cliente pasamos por ventas y por el detalle:

```sql
SELECT c.nombre AS cliente, v.fecha, p.nombre AS producto, d.cantidad
FROM ventas v
JOIN clientes c       ON c.id = v.cliente_id
JOIN detalle_ventas d ON d.venta_id = v.id
JOIN productos p      ON p.id = d.producto_id;
```

Un truco para no perderse: dibujá las tablas en un papel y uní con flechas las columnas que se relacionan, como en el diagrama del tema 01. Cada flecha es un `ON`.

## Una tabla consigo misma

`empleados` tiene `jefe_id`, que apunta a otro empleado. Para ver el nombre del jefe unimos la tabla con ella misma usando dos alias distintos:

```sql
SELECT e.nombre AS empleado, j.nombre AS jefe
FROM empleados e
LEFT JOIN empleados j ON j.id = e.jefe_id;
```

Usamos `LEFT JOIN` para que la gerente general, que no tiene jefe, no desaparezca.

## Los otros JOIN

1. `RIGHT JOIN` es un `LEFT JOIN` con las tablas al revés. SQLite lo acepta desde la versión 3.39, pero casi siempre se lee mejor dar vuelta las tablas y usar `LEFT JOIN`.
2. `FULL OUTER JOIN` devuelve todo de los dos lados. También existe en SQLite 3.39 o más nuevo.
3. `CROSS JOIN` combina cada fila de una tabla con cada fila de la otra. Sirve para armar combinaciones, por ejemplo todos los productos en todas las sucursales.

## Errores comunes

1. Olvidar el `ON` o poner mal la columna. El resultado se multiplica y los totales salen inflados.
2. Sumar después de un JOIN que repite filas. Si una venta tiene 3 líneas de detalle, la venta aparece 3 veces. Contá con `COUNT(DISTINCT v.id)` cuando quieras ventas y no líneas.
3. Filtrar en el `WHERE` una columna de la tabla derecha de un `LEFT JOIN`. Eso lo convierte en `INNER JOIN` sin que te des cuenta. Si el filtro es de la tabla derecha, ponelo en el `ON`.
