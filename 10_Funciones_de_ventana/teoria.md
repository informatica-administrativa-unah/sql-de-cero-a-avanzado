# 10. Funciones de ventana

Con `GROUP BY` las filas se juntan y se pierde el detalle: si agrupás por sucursal, ya no ves cada venta. Las funciones de ventana calculan cosas sobre un grupo de filas pero dejan cada fila en su lugar. Así podés tener en la misma fila la venta, el total de su sucursal y el lugar que ocupa en el ranking.

Necesitan SQLite 3.25 o más nuevo. El Python que tengás instalado casi seguro lo trae. En SQL Server, PostgreSQL, Oracle y MySQL 8 funcionan igual.

## La forma general

```sql
funcion() OVER (PARTITION BY columna ORDER BY columna)
```

1. `OVER (...)` es lo que la convierte en función de ventana.
2. `PARTITION BY` dice cómo se arman los grupos, igual que un `GROUP BY` pero sin juntar filas. Si no lo ponés, la ventana es toda la tabla.
3. `ORDER BY` dentro del `OVER` dice en qué orden se recorre cada grupo. Importa para rankings y acumulados.

## Agregaciones que no juntan filas

```sql
SELECT nombre, sucursal, salario_mensual,
       AVG(salario_mensual) OVER (PARTITION BY sucursal) AS promedio_sucursal
FROM empleados;
```

Cada empleado sigue en su fila, y al lado tiene el promedio de su sucursal. Con eso ya podés calcular cuánto se aleja cada quien del promedio.

## Rankings

| Función | Qué hace con los empates |
|---|---|
| `ROW_NUMBER()` | Numera 1, 2, 3, 4 sin repetir, aunque haya empate |
| `RANK()` | Empatados comparten número y se salta el siguiente: 1, 2, 2, 4 |
| `DENSE_RANK()` | Empatados comparten número y no se salta: 1, 2, 2, 3 |
| `NTILE(4)` | Reparte las filas en 4 grupos parejos (cuartiles) |

```sql
-- El producto más vendido de cada categoría
SELECT * FROM (
    SELECT cat.nombre AS categoria, p.nombre AS producto, SUM(d.cantidad) AS unidades,
           ROW_NUMBER() OVER (PARTITION BY cat.nombre ORDER BY SUM(d.cantidad) DESC) AS puesto
    FROM detalle_ventas d
    JOIN productos p    ON p.id = d.producto_id
    JOIN categorias cat ON cat.id = p.categoria_id
    GROUP BY cat.nombre, p.nombre
) t
WHERE puesto = 1;
```

No se puede filtrar una función de ventana en el `WHERE` de la misma consulta (el `WHERE` va antes, acordate del orden del tema 04). Por eso se envuelve en una subconsulta o en un `WITH`.

## Acumulados

```sql
SELECT mes, total,
       SUM(total) OVER (ORDER BY mes) AS acumulado
FROM (...ventas por mes...);
```

Con `ORDER BY` dentro del `OVER`, `SUM` suma desde la primera fila hasta la actual. Es el "acumulado del año" de cualquier reporte de gerencia.

## Mirar la fila anterior o la siguiente

`LAG(columna)` trae el valor de la fila anterior y `LEAD(columna)` el de la siguiente. Con eso se calcula el crecimiento contra el mes pasado:

```sql
SELECT mes, total,
       total - LAG(total) OVER (ORDER BY mes) AS diferencia
FROM (...ventas por mes...);
```

En la primera fila `LAG` da NULL, porque no hay mes anterior.

## Marcos de ventana

Podés decir exactamente qué filas entran en el cálculo:

```sql
AVG(total) OVER (ORDER BY mes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
```

Eso es un promedio móvil de 3 meses: el actual y los dos anteriores. Sirve para ver la tendencia sin que un mes raro te engañe.
