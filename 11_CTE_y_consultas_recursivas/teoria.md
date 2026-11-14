# 11. CTE y consultas recursivas

En el tema 06 escribimos subconsultas dentro de subconsultas y quedó algo difícil de leer. Una CTE (Common Table Expression, expresión de tabla común) es lo mismo pero con nombre y arriba de todo, para que la consulta se lea de arriba hacia abajo como una receta.

## WITH

```sql
WITH totales AS (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
)
SELECT ROUND(AVG(total), 2) AS ticket_promedio
FROM totales;
```

`totales` existe solo mientras corre esa consulta. No se guarda en la base como una vista.

## Varias CTE encadenadas

Se separan con coma, y cada una puede usar las anteriores:

```sql
WITH totales AS (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
),
promedio AS (
    SELECT AVG(total) AS valor FROM totales
)
SELECT t.venta_id, ROUND(t.total, 2) AS total
FROM totales t, promedio p
WHERE t.total > p.valor;
```

Comparalo con el ejemplo de "ventas que superan el ticket promedio" del tema 06. Hace lo mismo y se entiende a la primera.

## Cuándo usar CTE

1. Cuando un cálculo se usa dos veces en la misma consulta.
2. Cuando una consulta tiene tres o más niveles de subconsultas.
3. Cuando querés filtrar el resultado de una función de ventana (tema 10).

## Consultas recursivas

Una CTE recursiva se llama a sí misma. Sirve para datos que forman un árbol o una cadena: organigramas, categorías con subcategorías, cuentas contables con subcuentas, materiales que llevan otros materiales.

Siempre tiene dos partes unidas con `UNION ALL`:

1. El caso inicial: de dónde se arranca.
2. El paso recursivo: cómo se pasa de una fila a las siguientes. Se repite hasta que ya no salen filas nuevas.

```sql
-- Organigrama: desde la gerente general hacia abajo
WITH RECURSIVE organigrama AS (
    SELECT id, nombre, puesto, jefe_id, 1 AS nivel
    FROM empleados
    WHERE jefe_id IS NULL                      -- caso inicial

    UNION ALL

    SELECT e.id, e.nombre, e.puesto, e.jefe_id, o.nivel + 1
    FROM empleados e
    JOIN organigrama o ON e.jefe_id = o.id     -- paso recursivo
)
SELECT * FROM organigrama ORDER BY nivel;
```

En la primera vuelta sale Karla, la gerente. En la segunda, los que tienen a Karla de jefa. En la tercera, los que tienen de jefe a alguno de esos. Y así hasta que nadie más tiene jefe en la lista.

## Generar filas de la nada

Una recursiva también sirve para armar una lista de números o fechas, por ejemplo los meses del semestre, aunque en alguno no haya ventas:

```sql
WITH RECURSIVE meses(mes) AS (
    SELECT '2026-01-01'
    UNION ALL
    SELECT date(mes, '+1 month') FROM meses WHERE mes < '2026-06-01'
)
SELECT strftime('%Y-%m', mes) FROM meses;
```

La condición del `WHERE` es la que la hace parar. Si te la olvidás, la consulta no termina nunca. Si te pasa, en DB Browser hay un botón para detenerla y en la terminal se corta con Ctrl+C.

En SQL Server se escribe `WITH` sin la palabra `RECURSIVE`. En PostgreSQL y MySQL 8 es igual que en SQLite.
