-- Tema 04. Soluciones

-- Ejercicio 1
SELECT categoria_id, COUNT(*) AS productos
FROM productos
GROUP BY categoria_id;

-- Ejercicio 2
SELECT sucursal, ROUND(AVG(salario_mensual), 2) AS salario_promedio
FROM empleados
GROUP BY sucursal
ORDER BY salario_promedio DESC;

-- Ejercicio 3
SELECT periodo,
       ROUND(SUM(salario_base + horas_extra + bonificacion
                 - deduccion_ihss - deduccion_rap - deduccion_isr), 2) AS total_neto
FROM planilla
GROUP BY periodo
ORDER BY periodo;
-- Junio sale casi al doble porque en junio se paga el décimo cuarto mes (columna bonificacion).

-- Ejercicio 4
SELECT producto_id, SUM(cantidad) AS unidades
FROM detalle_ventas
GROUP BY producto_id
HAVING SUM(cantidad) > 40
ORDER BY unidades DESC;

-- Ejercicio 5
SELECT strftime('%Y', fecha_registro) AS anio, COUNT(*) AS clientes
FROM clientes
GROUP BY anio
ORDER BY anio;

-- Ejercicio 6
SELECT empleado_id,
       COUNT(*) AS ventas,
       SUM(CASE WHEN metodo_pago = 'Crédito' THEN 1 ELSE 0 END) AS al_credito
FROM ventas
GROUP BY empleado_id
ORDER BY ventas DESC;
