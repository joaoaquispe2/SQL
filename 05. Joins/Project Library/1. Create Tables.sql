CREATE TABLE Socios (
    id_socio SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(15)
);

CREATE TABLE Libros (
    id_libro SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    categoria VARCHAR(50)
);

CREATE TABLE Prestamos (
    id_prestamo SERIAL PRIMARY KEY,
    id_socio INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,

    CONSTRAINT fk_socio
        FOREIGN KEY (id_socio)
        REFERENCES Socios(id_socio),

    CONSTRAINT fk_libro
        FOREIGN KEY (id_libro)
        REFERENCES Libros(id_libro)
);

DROP TABLE Socios;

DROP TABLE Libros;

DROP TABLE Prestamos;