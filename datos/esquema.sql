-- Esquema de la base de práctica: Comercial El Guayabo (empresa ficticia)
-- Vende equipo de cómputo, papelería y mobiliario de oficina en tres sucursales:
-- Tegucigalpa, San Pedro Sula y La Ceiba. Montos en lempiras (L).
--
-- Todo lo que hay aquí es inventado: nombres, RTN, teléfonos y montos.
-- Las deducciones de planilla son números de práctica, no sirven para calcular una planilla real.

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS detalle_ventas;
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS inventario;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS planilla;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS departamentos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE departamentos (
    id      INTEGER PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE
);

CREATE TABLE empleados (
    id               INTEGER PRIMARY KEY,
    nombre           TEXT NOT NULL,
    apellido         TEXT NOT NULL,
    departamento_id  INTEGER NOT NULL REFERENCES departamentos(id),
    puesto           TEXT NOT NULL,
    sucursal         TEXT NOT NULL CHECK (sucursal IN ('Tegucigalpa', 'San Pedro Sula', 'La Ceiba')),
    fecha_ingreso    TEXT NOT NULL,             -- formato AAAA-MM-DD
    salario_mensual  REAL NOT NULL CHECK (salario_mensual > 0),
    jefe_id          INTEGER REFERENCES empleados(id)  -- NULL para la gerente general
);

CREATE TABLE planilla (
    id               INTEGER PRIMARY KEY,
    empleado_id      INTEGER NOT NULL REFERENCES empleados(id),
    periodo          TEXT NOT NULL,             -- formato AAAA-MM
    salario_base     REAL NOT NULL,
    horas_extra      REAL NOT NULL DEFAULT 0,   -- monto pagado por horas extra
    bonificacion     REAL NOT NULL DEFAULT 0,
    deduccion_ihss   REAL NOT NULL DEFAULT 0,
    deduccion_rap    REAL NOT NULL DEFAULT 0,
    deduccion_isr    REAL NOT NULL DEFAULT 0,
    UNIQUE (empleado_id, periodo)
);

CREATE TABLE clientes (
    id              INTEGER PRIMARY KEY,
    nombre          TEXT NOT NULL,
    tipo            TEXT NOT NULL CHECK (tipo IN ('Persona', 'Empresa')),
    rtn             TEXT UNIQUE,
    ciudad          TEXT NOT NULL,
    departamento    TEXT NOT NULL,              -- departamento de Honduras
    telefono        TEXT,
    correo          TEXT,                       -- algunos clientes no dejaron correo
    fecha_registro  TEXT NOT NULL
);

CREATE TABLE categorias (
    id      INTEGER PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE
);

CREATE TABLE productos (
    id            INTEGER PRIMARY KEY,
    nombre        TEXT NOT NULL,
    categoria_id  INTEGER NOT NULL REFERENCES categorias(id),
    precio        REAL NOT NULL CHECK (precio > 0),   -- precio de venta en lempiras
    costo         REAL NOT NULL CHECK (costo > 0),    -- lo que le cuesta a la empresa
    activo        INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1))
);

CREATE TABLE inventario (
    producto_id   INTEGER NOT NULL REFERENCES productos(id),
    sucursal      TEXT NOT NULL CHECK (sucursal IN ('Tegucigalpa', 'San Pedro Sula', 'La Ceiba')),
    existencia    INTEGER NOT NULL CHECK (existencia >= 0),
    stock_minimo  INTEGER NOT NULL DEFAULT 5,
    PRIMARY KEY (producto_id, sucursal)
);

CREATE TABLE ventas (
    id           INTEGER PRIMARY KEY,
    cliente_id   INTEGER NOT NULL REFERENCES clientes(id),
    empleado_id  INTEGER NOT NULL REFERENCES empleados(id),
    fecha        TEXT NOT NULL,                 -- formato AAAA-MM-DD
    sucursal     TEXT NOT NULL CHECK (sucursal IN ('Tegucigalpa', 'San Pedro Sula', 'La Ceiba')),
    metodo_pago  TEXT NOT NULL CHECK (metodo_pago IN ('Efectivo', 'Tarjeta', 'Transferencia', 'Crédito'))
);

CREATE TABLE detalle_ventas (
    id               INTEGER PRIMARY KEY,
    venta_id         INTEGER NOT NULL REFERENCES ventas(id),
    producto_id      INTEGER NOT NULL REFERENCES productos(id),
    cantidad         INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario  REAL NOT NULL,
    descuento        REAL NOT NULL DEFAULT 0    -- descuento en lempiras sobre la línea completa
);
