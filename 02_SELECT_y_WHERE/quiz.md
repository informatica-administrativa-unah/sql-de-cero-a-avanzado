# Quiz del tema 02: SELECT y WHERE

Hacelo en dos tiempos. Antes de leer la [teoría](teoria.md) contestá las tres preguntas de "Antes" sin buscar nada: si fallás, no pasa nada, es para que tu cabeza prepare el espacio. Al terminar el tema, hacé las cinco de "Después". Las respuestas están al final, no las mires hasta intentar.

## Antes de empezar

1. ¿Qué devuelve `SELECT * FROM clientes;`?
   - a) Solo la primera fila
   - b) Todas las columnas de todas las filas
   - c) Solo los nombres de las columnas
2. Querés ver solo los clientes de San Pedro Sula. ¿Qué cláusula usás?
   - a) `WHERE`
   - b) `ORDER BY`
   - c) `SELECT`
3. ¿cuántas filas creés que devuelve `SELECT * FROM clientes WHERE correo = NULL;`?
   - a) Las que no tienen correo
   - b) Todas
   - c) Ninguna

## Al terminar

1. ¿Cuál consulta devuelve los clientes que no dejaron correo?
   - a) `WHERE correo = NULL`
   - b) `WHERE correo IS NULL`
   - c) `WHERE correo = ''`
2. ¿Qué hace `SELECT DISTINCT ciudad FROM clientes;`?
   - a) Cuenta las ciudades
   - b) Muestra cada ciudad una sola vez
   - c) Ordena las ciudades
3. ¿Qué filas trae `WHERE nombre LIKE 'Ferre%'`?
   - a) Las que terminan en "Ferre"
   - b) Las que empiezan con "Ferre"
   - c) Las que tienen "Ferre" exactamente igual y nada más
4. Para mostrar el precio con 15% de ISV, ¿qué escribís en el `SELECT`?
   - a) `precio * 1.15 AS precio_con_isv`
   - b) `precio + 15`
   - c) `WHERE precio * 1.15`
5. ¿Para qué sirve `CASE WHEN precio > 5000 THEN 'Caro' ELSE 'Normal' END`?
   - a) Para filtrar filas
   - b) Para borrar filas
   - c) Para sacar una columna nueva con una etiqueta según una condición

## Respuestas

Antes: 1 b, 2 a, 3 c (nada es igual a NULL, ni siquiera NULL; en la base del curso devuelve 0 filas).
Después: 1 b (en la base del curso son 4 clientes), 2 b, 3 b, 4 a, 5 c.

Si fallaste dos o más de "Después", volvé a la sección que dice la teoría ("NULL no es cero ni texto vacío" para la 1, "Filtrar con WHERE" para la 3) y hacé los ejercicios 1 al 4.

Este quiz lo armó la comunidad con ayuda de IA. Si una respuesta está mal, abrí un issue de "error en material".
