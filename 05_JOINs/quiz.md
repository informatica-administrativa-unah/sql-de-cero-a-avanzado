# Quiz del tema 05: JOINs

Antes de leer la [teoría](teoria.md) contestá las tres de "Antes". Al terminar, las cinco de "Después". Respuestas al final.

## Antes de empezar

1. En la base, `ventas` guarda `cliente_id` y no el nombre del cliente. ¿Cómo sacás el nombre junto a cada venta?
   - a) Copiando el nombre a mano en cada venta
   - b) Uniendo `ventas` con `clientes` por el id
   - c) No se puede
2. ¿Qué es una llave foránea?
   - a) Una columna que apunta al id de otra tabla
   - b) Una columna que no puede repetirse
   - c) Una clave para entrar a la base
3. Si un cliente nunca compró, ¿aparece al unir `clientes` con `ventas`?
   - a) Siempre
   - b) Depende del tipo de JOIN
   - c) Nunca

## Al terminar

1. ¿Qué diferencia hay entre `INNER JOIN` y `LEFT JOIN`?
   - a) Ninguna
   - b) `LEFT JOIN` conserva todas las filas de la tabla de la izquierda, aunque no tengan pareja
   - c) `LEFT JOIN` solo sirve con dos tablas
2. En la base del curso, ¿cuántas filas devuelve `clientes c INNER JOIN ventas v ON v.cliente_id = c.id`?
   - a) 20
   - b) 64
   - c) 65
3. ¿Cómo encontrás los clientes que nunca compraron?
   - a) `LEFT JOIN ventas` y `WHERE ventas.id IS NULL`
   - b) `INNER JOIN` y `WHERE ventas.id = 0`
   - c) `UNION` de las dos tablas
4. ¿Qué pasa si escribís un JOIN y olvidás el `ON`?
   - a) Nada, SQLite lo adivina
   - b) Cada fila de una tabla se combina con todas las de la otra (producto cartesiano)
   - c) Devuelve cero filas
5. ¿Para qué se usa unir una tabla consigo misma, como `empleados` con `empleados` por `jefe_id`?
   - a) Para ordenar a los empleados
   - b) Para mostrar cada empleado junto a su jefe
   - c) Para borrar duplicados

## Respuestas

Antes: 1 b, 2 a, 3 b.
Después: 1 b, 2 b (cada venta tiene un cliente), 3 a (en la base es 1 cliente), 4 b, 5 b.

Si fallaste dos o más, repasá "LEFT JOIN" y "Encontrar lo que no tiene pareja" en la teoría y hacé los ejercicios del 1 al 5.

Quiz armado por la comunidad con ayuda de IA. Si algo está mal, abrí un issue de "error en material".
