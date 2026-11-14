-- Tema 02. Soluciones

-- Ejercicio 1
SELECT nombre, puesto, salario_mensual, salario_mensual * 12 AS salario_anual
FROM empleados;

-- Ejercicio 2
SELECT nombre, ciudad
FROM clientes
WHERE tipo = 'Empresa';

-- Ejercicio 3
SELECT nombre, precio
FROM productos
WHERE activo = 1
  AND precio < 500;

-- Ejercicio 4
SELECT nombre, ciudad, departamento
FROM clientes
WHERE nombre LIKE 'C%'
   OR departamento = 'Atlántida';

-- Ejercicio 5
SELECT nombre, ciudad
FROM clientes
WHERE tipo = 'Persona'
  AND rtn IS NULL;

-- Ejercicio 6
SELECT nombre, apellido, salario_mensual,
       CASE WHEN salario_mensual >= 25000 THEN 'Jefatura' ELSE 'Operativo' END AS nivel
FROM empleados;
