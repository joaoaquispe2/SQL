-- Crear Tabla

CREATE TABLE empleados (
    id INT PRIMARY KEY,
    nombre varchar(50),
    apellido varchar(50),
    edad int,
    salario decimal(10,2),
    departamento varchar(30),
    ciudad varchar(30),
    fecha_nacimiento date,
    fecha_contratacion date,
    bono decimal(8,2)
);

-- Eliminar Tabla

DROP TABLE empleados;