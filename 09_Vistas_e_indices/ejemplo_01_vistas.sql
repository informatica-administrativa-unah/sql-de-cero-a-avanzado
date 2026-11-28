-- Tema 09, ejemplo 1: vistas.
-- Este archivo crea objetos nuevos en la base. Para volver a empezar: python datos/crear_bd.py

DROP VIEW IF EXISTS v_ventas_detalle;

CREATE VIEW v_ventas_detalle AS
SELECT v.id AS venta_id, v.fecha, v.sucursal, v.metodo_pago,
       c.nombre AS cliente, p.nombre AS producto, cat.nombre AS categoria,
       d.cantidad, d.precio_unitario, d.descuento,
       d.cantidad * d.precio_unitario - d.descuento AS total_linea,
       d.cantidad * (d.precio_unitario - p.costo) - d.descuento AS ganancia_linea
FROM ventas v
JOIN clientes c       ON c.id = v.cliente_id
JOIN detalle_ventas d ON d.venta_id = v.id
JOIN productos p      ON p.id = d.producto_id
JOIN categorias cat   ON cat.id = p.categoria_id;

-- Ahora los reportes se escriben cortos.
SELECT sucursal,
       ROUND(SUM(total_linea), 2)    AS ventas,
       ROUND(SUM(ganancia_linea), 2) AS ganancia
FROM v_ventas_detalle
GROUP BY sucursal
ORDER BY ventas DESC;

SELECT categoria, ROUND(SUM(ganancia_linea), 2) AS ganancia
FROM v_ventas_detalle
GROUP BY categoria
ORDER BY ganancia DESC;

-- Una vista para Recursos Humanos sin salarios.
DROP VIEW IF EXISTS v_directorio;

CREATE VIEW v_directorio AS
SELECT e.nombre || ' ' || e.apellido AS empleado, e.puesto, d.nombre AS departamento, e.sucursal
FROM empleados e
JOIN departamentos d ON d.id = e.departamento_id;

SELECT * FROM v_directorio ORDER BY departamento, empleado;

-- Qué vistas existen.
SELECT name FROM sqlite_master WHERE type = 'view';
