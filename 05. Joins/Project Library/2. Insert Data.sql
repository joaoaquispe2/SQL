INSERT INTO Socios (nombre, apellido, telefono) VALUES
('Juan', 'Pérez', '987654321'),
('María', 'Gómez', '912345678'),
('Carlos', 'Ramírez', '955112233'),
('Ana', 'Torres', '944556677'),
('Luis', 'Vargas', '933221100'),
('Sofía', 'Castro', '966778899'),
('Pedro', 'Salazar', '988445566'),
('Lucía', 'Fernández', '977889900');

INSERT INTO Libros (titulo, autor, categoria) VALUES
('Cien años de soledad', 'Gabriel García Márquez', 'Novela'),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 'Novela'),
('El Principito', 'Antoine de Saint-Exupéry', 'Infantil'),
('1984', 'George Orwell', 'Ciencia Ficción'),
('Orgullo y Prejuicio', 'Jane Austen', 'Romance'),
('La Odisea', 'Homero', 'Clásico'),
('Harry Potter y la piedra filosofal', 'J.K. Rowling', 'Fantasía'),
('El Código Da Vinci', 'Dan Brown', 'Suspenso'),
('Drácula', 'Bram Stoker', 'Terror'),
('Moby Dick', 'Herman Melville', 'Aventura');

INSERT INTO Prestamos (id_socio, id_libro, fecha_prestamo, fecha_devolucion) VALUES
(1, 1, '2026-07-01', '2026-07-10'),
(1, 4, '2026-07-15', '2026-07-25'),
(2, 2, '2026-07-02', '2026-07-11'),
(2, 5, '2026-07-20', NULL),
(3, 3, '2026-07-03', '2026-07-12'),
(3, 7, '2026-07-22', NULL),
(4, 1, '2026-07-05', '2026-07-15'),
(4, 6, '2026-07-18', NULL),
(5, 4, '2026-07-06', '2026-07-16'),
(5, 8, '2026-07-23', NULL),
(6, 2, '2026-07-08', '2026-07-17'),
(6, 3, '2026-07-24', NULL),
(1, 5, '2026-07-26', NULL),
(2, 7, '2026-07-27', NULL),
(3, 1, '2026-07-28', NULL);