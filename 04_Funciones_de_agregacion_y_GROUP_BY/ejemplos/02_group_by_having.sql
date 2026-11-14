-- Tema 04, ejemplo 2: GROUP BY, HAVING y fechas.

-- Ventas por sucursal.
SELECT sucursal, COUNT(*) AS cantidad_ventas
FROM ventas
GROUP BY sucursal
ORDER BY cantidad_ventas DESC;

-- Ventas por mes.
SELECT strftime('%Y-%m', fecha) AS mes, COUNT(*) AS cantidad_ventas
FROM ventas
GROUP BY mes
ORDER BY mes;

-- Clientes con 5 compras o más.
SELECT cliente_id, COUNT(*) AS compras
FROM ventas
GROUP BY cliente_id
HAVING COUNT(*) >= 5
ORDER BY compras DESC;

-- Cuántas ventas se pagaron de cada forma, por sucursal.
SELECT sucursal,
       SUM(CASE WHEN metodo_pago = 'Efectivo'      THEN 1 ELSE 0 END) AS efectivo,
       SUM(CASE WHEN metodo_pago = 'Tarjeta'       THEN 1 ELSE 0 END) AS tarjeta,
       SUM(CASE WHEN metodo_pago = 'Transferencia' THEN 1 ELSE 0 END) AS transferencia,
       SUM(CASE WHEN metodo_pago = 'Crédito'       THEN 1 ELSE 0 END) AS credito
FROM ventas
GROUP BY sucursal;

-- Unidades en bodega por sucursal y cuántos productos están bajo el mínimo.
SELECT sucursal,
       SUM(existencia) AS unidades,
       SUM(CASE WHEN existencia < stock_minimo THEN 1 ELSE 0 END) AS bajo_minimo
FROM inventario
GROUP BY sucursal;

-- Días que lleva cada empleado en la empresa al 30 de junio de 2026.
SELECT nombre, apellido,
       CAST(julianday('2026-06-30') - julianday(fecha_ingreso) AS INTEGER) AS dias
FROM empleados
ORDER BY dias DESC;
