# SQL de cero a avanzado

Curso de SQL armado por estudiantes de Informática Administrativa de la UNAH para estudiantes. Lo hicimos porque en clase se ve SQL, pero casi siempre con pocos ejemplos y sin tiempo para practicar. Aquí cada tema trae teoría corta, ejemplos que podés correr y ejercicios con su solución aparte.

Todo usa la misma base de práctica: Comercial El Guayabo, una empresa hondureña inventada que vende equipo de cómputo, papelería y mobiliario en Tegucigalpa, San Pedro Sula y La Ceiba. Tiene clientes, productos, inventario, ventas, empleados y planilla en lempiras.

Este repo es de una comunidad estudiantil. No es material oficial de la UNAH ni de ninguna clase.

## Información del curso

| | |
|---|---|
| Carrera | Informática Administrativa, UNAH |
| Nivel | Desde cero. Sirve para las clases de bases de datos o para repasar antes de una entrevista |
| Motor | SQLite (un solo archivo, sin servidor) |
| Lo que necesitás | Python 3.10 o más nuevo, o DB Browser for SQLite |
| Temario | Sigue de guía el [curso de SQL de roadmap.sh](https://roadmap.sh/courses/sql), de básico a avanzado |

## Contenido

| Tema | De qué trata |
|---|---|
| [01 Qué es SQL](01_Que_es_SQL/teoria.md) | Tablas, llaves, la base del curso y cómo correr las consultas |
| [02 SELECT y WHERE](02_SELECT_y_WHERE/teoria.md) | Elegir columnas, filtrar filas, `LIKE`, `IN`, `NULL`, `CASE` |
| [03 Ordenar y limitar](03_Ordenar_y_limitar/teoria.md) | `ORDER BY`, `LIMIT`, `OFFSET` y paginación |
| [04 Funciones de agregación y GROUP BY](04_Funciones_de_agregacion_y_GROUP_BY/teoria.md) | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`, fechas |
| [05 JOINs](05_JOINs/teoria.md) | `INNER`, `LEFT`, una tabla consigo misma, encontrar lo que no tiene pareja |
| [06 Subconsultas](06_Subconsultas/teoria.md) | `IN`, `EXISTS`, correlacionadas, tablas derivadas |
| [07 INSERT, UPDATE y DELETE](07_INSERT_UPDATE_DELETE/teoria.md) | Cambiar datos sin romper nada, `RETURNING`, `ON CONFLICT` |
| [08 Crear tablas y restricciones](08_Crear_tablas_y_restricciones/teoria.md) | `CREATE TABLE`, llaves foráneas, `CHECK`, `ALTER TABLE` |
| [09 Vistas e índices](09_Vistas_e_indices/teoria.md) | `CREATE VIEW`, `CREATE INDEX`, `EXPLAIN QUERY PLAN` |
| [10 Funciones de ventana](10_Funciones_de_ventana/teoria.md) | `OVER`, `PARTITION BY`, rankings, acumulados, `LAG` |
| [11 CTE y consultas recursivas](11_CTE_y_consultas_recursivas/teoria.md) | `WITH`, organigramas y calendarios con `WITH RECURSIVE` |
| [12 Transacciones](12_Transacciones/teoria.md) | `BEGIN`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`, ACID |

Cada carpeta tiene lo mismo:

```
05_JOINs/
├── teoria.md          lo que tenés que leer primero
├── ejemplo_*          consultas comentadas para correr y modificar
├── ejercicios.sql     enunciados con espacio para tu respuesta
└── soluciones.sql     una forma de resolverlos (hay otras)
```

## Cómo empezar

1. Hacé tu propia copia con el botón verde "Use this template" y "Create a new repository" (o con fork), y clonala: `git clone https://github.com/TU_USUARIO/sql-de-cero-a-avanzado.git`. Si solo querés leer, también sirve "Code" y "Download ZIP". Tener tu copia en GitHub te deja usar la revisión automática que se explica más abajo.
2. Creá la base de práctica. Desde la carpeta del repo:

   ```
   python datos/crear_bd.py
   ```

   Eso crea `empresa.db` usando solo Python, sin instalar nada más. Si un ejercicio te deja los datos raros, corrélo otra vez y la base vuelve a como estaba.

3. Corré las consultas de una de estas dos formas:
   1. Con [DB Browser for SQLite](https://sqlitebrowser.org/dl/): abrí `empresa.db`, andá a la pestaña "Ejecutar SQL", pegá la consulta y ejecutala.
   2. Desde la terminal: `python datos/correr.py 02_SELECT_y_WHERE/ejemplo_02_where.sql`

Si no tenés Python, también podés crear la base en DB Browser: "Nueva base de datos", después "Ejecutar SQL" y pegá primero `datos/esquema.sql` y luego `datos/datos.sql`.

## Cómo estudiar con esto

1. Leé la teoría del tema, sin apuro.
2. Corré los ejemplos y cambiales algo: otra sucursal, otro mes, otra columna. Si no lo rompiste al menos una vez, no lo exploraste.
3. Hacé los ejercicios en tu copia del archivo. Si te trabás más de 15 minutos, mirá la solución, cerrala y volvé a escribir la consulta sin verla.
4. Las soluciones no son la única respuesta. Si la tuya da el mismo resultado de otra forma, está bien.

## Revisá tus respuestas solo

El repo trae un revisor que compara tus respuestas con las soluciones. No te dice la respuesta: te dice qué ejercicio está bien, cuál falta y qué no cuadra.

1. Escribí tu respuesta debajo de `-- Tu respuesta:` en cada `ejercicios.sql`. Arriba de cada una dice cuántas filas y qué columnas devuelve la solución, para que sepás a qué apuntarle.
2. Corré el revisor desde la carpeta del curso:

   ```
   python herramientas/revisar.py        todos los temas
   python herramientas/revisar.py 05     solo el tema 05
   ```

   Para verificar el formato de los quizzes del curso, corré `python herramientas/revisar_quiz.py` (o `python herramientas/revisar_quiz.py 05` para un solo tema).

3. Cada ejercicio sale con una de estas marcas:

   | Marca | Qué significa |
   |---|---|
   | `BIEN` | Tu resultado y cómo quedó la base coinciden con la solución |
   | `REVISAR` | Algo no cuadra. Te dice qué: cuántas filas, qué columna falta, el orden, o el error de SQLite |
   | `PENDIENTE` | Todavía no escribiste nada |
   | `A MANO` | Se responde en un comentario. Comparalo vos con la solución |

4. Hacé commit y push a tu copia. GitHub corre el mismo revisor en cada push (está en `.github/workflows/revisar.yml`). En la pestaña "Actions" o en el círculo junto a tu último commit ves el resultado: verde si todo lo que se revisa solo está bien, rojo si hay algo en `REVISAR` o `PENDIENTE`. Hacé clic en el rojo para ver el detalle por ejercicio.

Es normal que esté en rojo mientras vas avanzando: los temas que no has hecho cuentan como pendientes. Si querés ir tema por tema en tu compu, usá el número del tema.

Cómo compara, para que no te agarre de sorpresa:

1. Importan los valores, no el nombre de las columnas. Si le pusiste otro alias, no pasa nada.
2. El orden de las filas solo cuenta cuando la solución termina con `ORDER BY`.
3. Podés mostrar columnas de más. Si te falta una, te dice cuál.
4. Los decimales se comparan redondeados a 2.
5. En los ejercicios que cambian datos (temas 07, 08 y 12) también revisa que la base quede igual que con la solución.
6. Corre todo en una base en memoria, así que no toca tu `empresa.db`.

Si encontrás una respuesta correcta que el revisor marca mal, abrí un issue con tu consulta. Hay formas válidas de resolver algo que dan un resultado un poco distinto, y queremos saberlo.

## Usalo en Codespaces, sin instalar nada

Si no tenés Python en tu compu, abrí tu copia en GitHub Codespaces: botón "Code", pestaña "Codespaces", "Create codespace on main". Se abre un VS Code en el navegador con Python listo, y ahí corrés `python datos/crear_bd.py` y el revisor igual que en tu compu. Las cuentas personales traen horas gratis al mes y los estudiantes verificados en GitHub Education tienen más ([detalle de la cuota](https://docs.github.com/es/billing/managing-billing-for-your-products/managing-billing-for-github-codespaces/about-billing-for-github-codespaces)). Abrilo en tu copia y no en el repo de la organización, así el uso cuenta en tu cuota personal. Cuando termines, detené el codespace para no gastar horas.

## La base de práctica

| Tabla | Filas | Qué guarda |
|---|---:|---|
| `departamentos` | 7 | Áreas de la empresa |
| `empleados` | 16 | Puesto, sucursal, salario y jefe de cada persona |
| `planilla` | 48 | Pagos de abril a junio de 2026, con décimo cuarto en junio |
| `clientes` | 20 | Personas y empresas de varios departamentos del país |
| `categorias` | 5 | Computadoras, accesorios, papelería, mobiliario, impresión |
| `productos` | 21 | Precio de venta y costo en lempiras |
| `inventario` | 63 | Existencias por producto y sucursal |
| `ventas` | 64 | Ventas de enero a junio de 2026 |
| `detalle_ventas` | 167 | Lo que se vendió en cada venta |

Los nombres, RTN, teléfonos y montos son inventados. Las deducciones de planilla (IHSS, RAP, ISR) son números para practicar, no sirven para calcular una planilla real.

El esquema está en [`datos/esquema.sql`](datos/esquema.sql) y los datos en [`datos/datos.sql`](datos/datos.sql).

## Cómo contribuir

Encontraste un error, se te ocurrió un ejercicio mejor o querés agregar un tema. Dale:

1. Hacé fork del repo y creá una rama: `git checkout -b tema-05-ejercicio-nuevo`
2. Si agregás o cambiás consultas, corré `python datos/crear_bd.py` y después tu archivo con `datos/correr.py` para confirmar que funciona sobre una base recién creada. Si tocás ejercicios o soluciones, corré también `python herramientas/revisar.py --soluciones`, que es lo que revisa GitHub en cada pull request.
3. Abrí un pull request contando qué cambiaste y por qué.

Para dudas o ideas sin código, abrí un issue.

## Colaboradores

Gracias a quienes aportan a este repo. Cuando tu PR se fusiona, quien lo revisa te agrega aquí con lo que hiciste.

- [@Dio77799](https://github.com/Dio77799): autor y mantenimiento
- [@victorvlr](https://github.com/victorvlr): `revisar_quiz.py`, que revisa el formato de los quizzes (#12)

## Licencia

[MIT](LICENSE). Podés usar, copiar y adaptar el material, también en tus clases o tutorías, siempre que dejés el aviso de la licencia.
