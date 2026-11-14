# 06. Subconsultas

Una subconsulta es un `SELECT` dentro de otro. Sirve cuando para contestar una pregunta primero necesitás contestar otra. "¿Qué productos cuestan más que el promedio?" necesita saber primero cuál es el promedio.

## Subconsulta que devuelve un solo valor

```sql
SELECT nombre, precio
FROM productos
WHERE precio > (SELECT AVG(precio) FROM productos);
```

La de adentro se calcula, da un número, y la de afuera lo usa como si lo hubieras escrito a mano. Si la subconsulta devuelve más de una fila en un lugar donde se espera un valor, SQL Server y PostgreSQL te dan error. SQLite agarra la primera fila sin avisar, así que ojo.

## Subconsulta con IN

Cuando la de adentro devuelve una lista:

```sql
-- Clientes que han pagado al crédito alguna vez
SELECT nombre
FROM clientes
WHERE id IN (SELECT cliente_id FROM ventas WHERE metodo_pago = 'Crédito');
```

`NOT IN` sirve para lo contrario, pero tiene una trampa: si la lista trae un NULL, `NOT IN` no devuelve nada. Para "los que no tienen" es más seguro `NOT EXISTS`.

## EXISTS y NOT EXISTS

`EXISTS` pregunta "¿hay al menos una fila?". No le importa qué columnas devuelve la subconsulta:

```sql
-- Productos que nunca se han vendido
SELECT nombre
FROM productos p
WHERE NOT EXISTS (
    SELECT 1 FROM detalle_ventas d WHERE d.producto_id = p.id
);
```

## Subconsultas correlacionadas

En el ejemplo de arriba la subconsulta usa `p.id`, que viene de la consulta de afuera. Eso la hace correlacionada: se evalúa una vez por cada fila de afuera. Otro caso típico:

```sql
-- Empleados que ganan más que el promedio de SU departamento
SELECT e.nombre, e.apellido, e.salario_mensual
FROM empleados e
WHERE e.salario_mensual > (
    SELECT AVG(e2.salario_mensual)
    FROM empleados e2
    WHERE e2.departamento_id = e.departamento_id
);
```

## Subconsulta en el FROM

El resultado de un `SELECT` también es una tabla, y se puede consultar. Le tenés que poner alias:

```sql
SELECT AVG(total) AS ticket_promedio
FROM (
    SELECT venta_id, SUM(cantidad * precio_unitario - descuento) AS total
    FROM detalle_ventas
    GROUP BY venta_id
) t;
```

A esto se le llama tabla derivada. En el tema 11 vemos `WITH`, que hace lo mismo pero se lee mucho mejor.

## Subconsulta en el SELECT

También puede ir como una columna, siempre que devuelva un solo valor por fila:

```sql
SELECT c.nombre,
       (SELECT MAX(v.fecha) FROM ventas v WHERE v.cliente_id = c.id) AS ultima_compra
FROM clientes c;
```

## Subconsulta o JOIN

Muchas preguntas se pueden contestar de las dos formas. No hay una respuesta única. Una guía práctica:

1. Si necesitás columnas de las dos tablas en el resultado, JOIN.
2. Si solo querés filtrar ("los que tienen", "los que no tienen"), `EXISTS` o `NOT EXISTS` suele leerse más claro.
3. Si la pregunta es "comparado con un total o promedio", subconsulta.
