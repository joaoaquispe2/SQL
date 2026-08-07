-- Solo Año de contratacion

SELECT nombre, apellido, extract(year from fecha_contratacion) AS anio_contratacion 
FROM empleados;

-- Nombre completo de los empleados

SELECT concat(nombre, ' ',apellido) AS nombre_completo FROM empleados;

-- Salario más bono

SELECT salario + bono AS pago FROM empleados;

-- Empleados contratados antes del 2020

SELECT * FROM empleados
WHERE extract(year from fecha_contratacion) < 2020
ORDER BY fecha_contratacion;

-- Años que lleva trabajando cada empleado

SELECT nombre, apellido, extract(year from age(current_timestamp, fecha_contratacion)) 
AS anios_trabajando FROM empleados;

-- Empleados nacidos en diciembre

SELECT * FROM empleados
WHERE extract(month from fecha_nacimiento) = 12
ORDER BY fecha_nacimiento;

-- Empleados con nombre de 5 letras

SELECT * FROM empleados
WHERE char_length(nombre) = 5;

-- Formato de empleados: APELLIDO, Nombre

SELECT concat(upper(apellido), ', ', nombre) AS nombre_completo FROM empleados;

-- Correo de empleados

SELECT concat(lower(nombre), '.', lower(apellido), '@empresa.com') AS correo
FROM empleados;