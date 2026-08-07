-- Constraints

/*
Las Constraitns son reglas aplicadas a las
columnas de datos que limitan los datos o los
tipos de datos que se pueden ingresar, actualizar
o eliminar. Se ingresan como cláusulas al momento
de crear una tabla
*/

/*
A. Not Null
Indica que el registro no puede quedar vacío, se usa
para evitar que el espacio quede en blanco
*/

CREATE TABLE persona {
	nombre int NOT NULL,
	apellido varchar(50) NOT NULL
};

/*
B. Unique
Indica que el registro debe ser único e irrepetible,
para todos los registros se tendrá un valor
distino y único
*/

CREATE TABLE persona {
	nombre int NOT NULL,
	apellido varchar(50) NOT NULL,
	dni int UNIQUE
};

/*
C. Primary Key
Una llave primaria es el identificador único
de una Tabla, une las Constraints NOT NULL y
UNIQUE en una sola 
*/

CREATE TABLE persona {
	codigo_persona int PRIMARY KEY,
	nombre int NOT NULL,
	apellido varchar(50) NOT NULL,
	dni int UNIQUE
};

/*
D. Foreing Key
Una llave foránea es un identificador de otra
Tabla en la misma; por lo general este es 
otra llave primaria. Se usa para unir tablas 
usando REFERENCES y la columna respectiva
*/

CREATE TABLE persona {
	codigo_persona int PRIMARY KEY,
	nombre int NOT NULL,
	apellido varchar(50) NOT NULL,
	dni int UNIQUE,
	codigo_empleo int,
	FOREIGN KEY (codigo_empleo) REFERENCES empleos(codigo_empleo)
};

/*
E. Check
Usado para combrobar si el registro ingresado
cumple una cierta condición
*/

CREATE TABLE persona {
	codigo_persona int PRIMARY KEY,
	nombre int NOT NULL,
	apellido varchar(50) NOT NULL,
	dni int UNIQUE,
	edad int CHECK (edad >=18),
	codigo_empleo int,
	FOREIGN KEY (codigo_empleo) REFERENCES empleos(codigo_empleo)
};

/*
D. Default
Se usa para designar un valor por defecto en
un registro en caso que no se haya ingresado el 
valor al ingresar datos
*/

CREATE TABLE persona {
	codigo_persona int PRIMARY KEY,
	nombre int NOT NULL,
	apellido varchar(50) NOT NULL,
	dni int UNIQUE,
	edad int CHECK (edad >=18),
	fecha_ingreso date DEFAULT current_date,
	codigo_empleo int,
	FOREIGN KEY (codigo_empleo) REFERENCES empleos(codigo_empleo)
};
