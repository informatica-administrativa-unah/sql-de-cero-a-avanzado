-- Tema 01, ejemplo 2: seguir una llave foránea "a mano".

-- La venta 1 tiene un cliente_id y un empleado_id.
SELECT * FROM ventas WHERE id = 1;

-- Con esos números buscamos al cliente y al empleado en sus tablas.
-- En el tema 05 vamos a hacer esto en una sola consulta con JOIN.
SELECT id, nombre, ciudad FROM clientes
WHERE id = (SELECT cliente_id FROM ventas WHERE id = 1);

SELECT id, nombre, apellido, puesto FROM empleados
WHERE id = (SELECT empleado_id FROM ventas WHERE id = 1);

-- Y qué productos se llevaron en esa venta.
SELECT * FROM detalle_ventas WHERE venta_id = 1;
