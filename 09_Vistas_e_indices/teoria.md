# 09. Vistas e índices

Dos herramientas que no cambian lo que la base guarda, pero sí cómo trabajás con ella. Las vistas te ahorran escribir el mismo JOIN veinte veces. Los índices hacen que las consultas no se pongan lentas cuando la tabla crece.

## Vistas

Una vista es una consulta guardada con nombre. Se usa como si fuera una tabla:

```sql
CREATE VIEW v_ventas_detalle AS
SELECT v.id AS venta_id, v.fecha, v.sucursal,
       c.nombre AS cliente, p.nombre AS producto,
       d.cantidad, d.precio_unitario, d.descuento,
       d.cantidad * d.precio_unitario - d.descuento AS total_linea
FROM ventas v
JOIN clientes c       ON c.id = v.cliente_id
JOIN detalle_ventas d ON d.venta_id = v.id
JOIN productos p      ON p.id = d.producto_id;

SELECT sucursal, SUM(total_linea) FROM v_ventas_detalle GROUP BY sucursal;
```

Para qué sirven en la vida real:

1. Esconder la complejidad. El de contabilidad consulta `v_ventas_detalle` sin saber que por detrás hay cuatro tablas.
2. Dar acceso parcial. En motores con usuarios (SQL Server, PostgreSQL) le das permiso a alguien sobre una vista que no muestra salarios, en vez de darle la tabla completa.
3. Tener una sola definición. Si cambia cómo se calcula el total, se cambia en la vista y todos los reportes quedan bien.

Una vista no guarda datos: cada vez que la consultás, corre la consulta de nuevo. Por eso siempre está al día.

Para cambiarla, en SQLite se borra y se crea otra vez:

```sql
DROP VIEW IF EXISTS v_ventas_detalle;
```

## Índices

Un índice es como el índice de un libro: en vez de leer todas las páginas buscando "JOIN", vas al final, buscás la palabra y saltás a la página. Sin índice, para encontrar las ventas de un cliente el motor lee la tabla completa, fila por fila.

```sql
CREATE INDEX idx_ventas_cliente ON ventas (cliente_id);
```

Con 64 ventas no se nota nada. Con 2 millones, la diferencia es entre una consulta que tarda un instante y una que tarda minutos.

## Ver qué hace el motor: EXPLAIN QUERY PLAN

```sql
EXPLAIN QUERY PLAN
SELECT * FROM ventas WHERE cliente_id = 7;
```

Sin índice dice algo como `SCAN ventas`: lee todo. Con el índice dice `SEARCH ventas USING INDEX idx_ventas_cliente`: va directo. En SQL Server se ve con el plan de ejecución gráfico y en PostgreSQL y MySQL con `EXPLAIN`.

## Cuándo crear un índice

1. Columnas que usás mucho en `WHERE`, en `JOIN ... ON` o en `ORDER BY`.
2. Llaves foráneas. SQLite no les crea índice solo, y casi siempre se usan en JOIN.
3. Columnas que se repiten poco. Un índice sobre `metodo_pago`, que tiene 4 valores posibles, ayuda poco.

Y cuándo no:

1. Tablas chicas.
2. Tablas donde se inserta mucho y se consulta poco. Cada índice hace más lento cada `INSERT`, `UPDATE` y `DELETE`, porque también hay que actualizar el índice.

## Índices únicos y compuestos

```sql
-- No deja repetir el correo de un cliente
CREATE UNIQUE INDEX idx_clientes_correo ON clientes (correo);

-- Sirve para filtrar por sucursal y fecha a la vez, o solo por sucursal
CREATE INDEX idx_ventas_sucursal_fecha ON ventas (sucursal, fecha);
```

En un índice compuesto el orden de las columnas importa: `(sucursal, fecha)` ayuda a buscar por sucursal sola, pero no por fecha sola.

La llave primaria y las columnas `UNIQUE` ya tienen su índice automático.
