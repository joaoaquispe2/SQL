CREATE TABLE clientes(
	id_cliente INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	apellido VARCHAR(50) NOT NULL,
	correo VARCHAR(100) UNIQUE,
	ciudad VARCHAR(50),
	fecha_registro DATE NOT NULL
);

CREATE TABLE libros(
	id_libro INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	titulo VARCHAR(120) NOT NULL,
	autor VARCHAR(80) NOT NULL,
	categoria VARCHAR(40),
	precio NUMERIC(8,2) NOT NULL,
	stock INT NOT NULL
);

CREATE TABLE prestamos(
	id_prestamo INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	id_cliente INT NOT NULL,
	id_libro INT NOT NULL,
	fecha_prestamo DATE NOT NULL,
	fecha_devolucion DATE,
	estado VARCHAR(20) NOT NULL,

	CONSTRAINT fk_cliente
		FOREIGN KEY(id_cliente)
		REFERENCES clientes(id_cliente),

	CONSTRAINT fk_libro
		FOREIGN KEY(id_libro)
		REFERENCES libros(id_libro)
);

DROP TABLE libros;
DROP TABLE prestamos;
DROP TABLE clientes;