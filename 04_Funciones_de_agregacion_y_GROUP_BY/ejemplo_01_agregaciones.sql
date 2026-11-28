-- Tema 04, ejemplo 1: resumir toda una tabla.

-- Cuántos clientes hay, cuántos dejaron correo y en cuántas ciudades están.
SELECT COUNT(*)               AS total_clientes,
       COUNT(correo)          AS con_correo,
       COUNT(DISTINCT ciudad) AS ciudades
FROM clientes;

-- Total de la planilla de mayo: salarios, extras y deducciones.
SELECT SUM(salario_base)                                     AS salarios,
       SUM(horas_extra)                                      AS extras,
       SUM(deduccion_ihss + deduccion_rap + deduccion_isr)   AS deducciones
FROM planilla
WHERE periodo = '2026-05';

-- Salario más bajo, más alto y promedio de la empresa.
SELECT MIN(salario_mensual)           AS minimo,
       MAX(salario_mensual)           AS maximo,
       ROUND(AVG(salario_mensual), 2) AS promedio
FROM empleados;

-- Total vendido en todo el semestre (cantidad por precio, menos descuentos).
SELECT ROUND(SUM(cantidad * precio_unitario - descuento), 2) AS total_vendido
FROM detalle_ventas;
