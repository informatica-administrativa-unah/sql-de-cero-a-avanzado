# 12. Transacciones

Registrar una venta no es una sola sentencia. Hay que crear la venta, insertar cada línea de detalle y rebajar el inventario. Si la luz se va (y en Honduras se va) después de insertar el detalle pero antes de rebajar el inventario, la base queda diciendo que hay laptops que ya se vendieron. Una transacción evita eso: o se hace todo, o no se hace nada.

## BEGIN, COMMIT y ROLLBACK

```sql
BEGIN;

INSERT INTO ventas (...) VALUES (...);
INSERT INTO detalle_ventas (...) VALUES (...);
UPDATE inventario SET existencia = existencia - 1 WHERE ...;

COMMIT;
```

1. `BEGIN` abre la transacción.
2. Todo lo que hagás después queda "en borrador". Vos lo ves, pero no es definitivo.
3. `COMMIT` lo vuelve definitivo.
4. `ROLLBACK` tira el borrador y la base queda como estaba antes del `BEGIN`.

Si el programa se cae a medio camino sin llegar al `COMMIT`, el motor hace el `ROLLBACK` solo.

Sin `BEGIN`, cada sentencia es su propia transacción y se guarda apenas termina. A eso se le llama autocommit.

## ACID, en palabras simples

Es la sigla que te van a preguntar en el examen. Son las cuatro promesas de una transacción:

| Letra | Nombre | Qué promete |
|---|---|---|
| A | Atomicidad | Todo o nada |
| C | Consistencia | Al terminar, se cumplen todas las restricciones (llaves, CHECK, NOT NULL) |
| I | Aislamiento | Si dos personas trabajan a la vez, una no ve el borrador de la otra |
| D | Durabilidad | Lo que pasó el COMMIT sobrevive aunque se apague la computadora |

## SAVEPOINT: deshacer solo una parte

Dentro de una transacción podés marcar puntos y regresar a uno sin perder todo:

```sql
BEGIN;
INSERT INTO ventas (...) VALUES (...);
SAVEPOINT antes_del_detalle;
INSERT INTO detalle_ventas (...) VALUES (...);   -- me equivoqué de producto
ROLLBACK TO antes_del_detalle;                  -- se deshace solo el detalle
INSERT INTO detalle_ventas (...) VALUES (...);   -- el correcto
COMMIT;
```

## Cuándo el ROLLBACK lo decide un programa

En la vida real nadie escribe `ROLLBACK` a mano después de ver un error. Lo hace el sistema: el programa en Python, Java o C# abre la transacción, corre las sentencias y si alguna falla (por ejemplo un `CHECK (existencia >= 0)` porque no hay suficiente producto) hace `ROLLBACK` y le avisa al usuario. Por eso en la tabla `inventario` la existencia tiene `CHECK (existencia >= 0)`: es la base la que impide vender lo que no hay.

## Bloqueos

Mientras una transacción escribe, otras tienen que esperar para escribir lo mismo. Por eso las transacciones tienen que ser cortas: no abras un `BEGIN` y te vayás a almorzar. En SQLite toda la base se bloquea para escritura mientras dura la transacción. SQL Server, PostgreSQL y MySQL bloquean por fila, pero la regla de hacerlas cortas aplica igual.

## Cómo practicar este tema

Usá `python datos/correr.py archivo.sql`, que manda cada sentencia tal cual, con sus `BEGIN` y `COMMIT`.

DB Browser for SQLite maneja sus propias transacciones (por eso tiene los botones "Escribir cambios" y "Deshacer cambios"). Si te da un error con `BEGIN`, quitá el `BEGIN` y el `COMMIT` del script y usá esos botones, que hacen lo mismo.
