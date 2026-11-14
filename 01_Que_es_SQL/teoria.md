# 01. Qué es SQL

SQL es el lenguaje que usamos para hablarle a una base de datos relacional. Con SQL le pedimos datos, guardamos datos nuevos, cambiamos los que ya están y decidimos cómo se guardan. Casi todo sistema administrativo que vas a ver en la carrera (facturación, planilla, inventario, matrícula) tiene una base de datos por detrás, y alguien tuvo que escribir SQL para que funcionara.

## Tablas, filas y columnas

Una base de datos relacional guarda la información en tablas. Pensá en una hoja de Excel bien ordenada:

| id | nombre | tipo | ciudad |
|---:|---|---|---|
| 1 | Ferretería Los Pinos | Empresa | Tegucigalpa |
| 2 | María José Hernández | Persona | Tegucigalpa |
| 4 | Juan Carlos Mendoza | Persona | San Pedro Sula |

Cada fila es un registro (un cliente). Cada columna es un dato de ese registro y tiene un tipo: texto, número entero, número con decimales, fecha.

La diferencia con Excel es que la base no te deja meter cualquier cosa. Si la columna `precio` dice que no puede quedar vacía, no queda vacía. Esas reglas se llaman restricciones y las vemos en el tema 08.

## Llave primaria y llave foránea

La llave primaria (`PRIMARY KEY`) es la columna que identifica a cada fila sin repetirse. En casi todas nuestras tablas es `id`.

La llave foránea (`FOREIGN KEY`) es una columna que apunta a la llave primaria de otra tabla. En `ventas`, la columna `cliente_id` dice qué cliente hizo la compra. Así no copiamos el nombre del cliente en cada venta: guardamos su número y lo buscamos cuando hace falta. Eso es lo "relacional".

## La base del curso: Comercial El Guayabo

Todo el curso usa la misma empresa inventada. Comercial El Guayabo vende computadoras, accesorios, papelería, mobiliario e impresoras en tres sucursales: Tegucigalpa, San Pedro Sula y La Ceiba. Los montos están en lempiras.

```
departamentos 1───* empleados 1───* planilla
                      │  └ jefe_id apunta a otro empleado
                      │
clientes 1───* ventas *┘
                 │
                 1───* detalle_ventas *───1 productos *───1 categorias
                                              │
                                              1───* inventario (una fila por sucursal)
```

`1───*` se lee "uno a muchos": un cliente tiene muchas ventas, una venta tiene muchas líneas de detalle.

| Tabla | Qué guarda |
|---|---|
| `departamentos` | Gerencia, Ventas, Finanzas, Tecnología, Bodega, Recursos Humanos, Mercadeo |
| `empleados` | 16 personas, su puesto, sucursal, salario y quién es su jefe |
| `planilla` | Pagos de abril a junio de 2026, con deducciones de práctica |
| `clientes` | 20 clientes, personas y empresas de varios departamentos del país |
| `categorias` y `productos` | 21 productos con precio de venta y costo |
| `inventario` | Existencias de cada producto en cada sucursal |
| `ventas` y `detalle_ventas` | 64 ventas de enero a junio de 2026 y lo que se vendió en cada una |

Las deducciones de la planilla (IHSS, RAP, ISR) son números para practicar. No los uses para calcular una planilla de verdad.

## Los grupos de sentencias

No hace falta memorizar los nombres, pero te los van a preguntar en algún examen:

1. Consultar: `SELECT`. Es lo que más vas a escribir.
2. Manipular datos (DML): `INSERT`, `UPDATE`, `DELETE`.
3. Definir estructura (DDL): `CREATE`, `ALTER`, `DROP`.
4. Controlar transacciones: `BEGIN`, `COMMIT`, `ROLLBACK`.

## SQLite y los otros motores

Usamos SQLite porque la base entera es un solo archivo (`empresa.db`) y no hay que instalar un servidor. En el trabajo te vas a topar con SQL Server, MySQL, PostgreSQL u Oracle. Casi todo lo que aprendés aquí funciona igual en todos. Cuando algo cambia (por ejemplo `LIMIT` en SQLite contra `TOP` en SQL Server) lo avisamos en la teoría.

## Cómo correr las consultas

Primero creá la base desde la raíz del curso:

```
python datos/crear_bd.py
```

Después tenés dos caminos:

1. Abrí `empresa.db` en DB Browser for SQLite, pestaña "Ejecutar SQL", pegá la consulta y dale al botón de ejecutar.
2. Desde la terminal: `python datos/correr.py 01_Que_es_SQL/ejemplos/01_explorar_la_base.sql`

## Reglas de escritura que conviene agarrar desde ya

1. SQL no distingue mayúsculas en las palabras clave. `select` y `SELECT` hacen lo mismo. Escribimos las palabras clave en mayúscula para que se lean mejor.
2. Los textos van entre comillas simples: `'Tegucigalpa'`. Las comillas dobles son para nombres de columnas raros.
3. Cada sentencia termina en punto y coma.
4. Los comentarios empiezan con `--` y llegan hasta el final de la línea.
