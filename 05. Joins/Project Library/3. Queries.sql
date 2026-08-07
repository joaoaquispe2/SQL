SELECT * FROM libros;
SELECT * FROM socios;
SELECT * FROM prestamos;

-- Nombre socio y título de libro prestado

SELECT a1.nombre AS socio, c1.titulo AS titulo_libro
FROM socios AS a1
INNER JOIN prestamos AS b1 ON a1.id_socio = b1.id_socio
INNER JOIN libros AS c1 ON b1.id_libro = c1.id_libro
ORDER BY socio;

-- Libros de la categoría Novela prestados

SELECT a1.titulo, a1.categoria, b1.id_prestamo, b1.fecha_prestamo
FROM libros AS a1
INNER JOIN prestamos AS b1 ON a1.id_libro = b1.id_libro
WHERE a1.categoria = 'Novela'
ORDER BY a1.id_libro;

-- Préstamos realizados a María

SELECT a1.nombre, a1.apellido, b1.id_prestamo, b1.fecha_prestamo
FROM socios AS a1
INNER JOIN prestamos AS b1 ON a1.id_socio = b1.id_socio
WHERE a1.nombre = 'María';

-- Cantidad de préstamos realizado a cada socio

SELECT a1.nombre, count(*) AS cantidad_prestamos
FROM socios AS a1
INNER JOIN prestamos AS b1 ON a1.id_socio = b1.id_socio
GROUP BY a1.nombre;

-- Cantidad de préstamos por categoría de libro

SELECT a1.categoria, count(*)
FROM libros AS a1
INNER JOIN prestamos AS b1 ON a1.id_libro = b1.id_libro
GROUP BY a1.categoria;

-- Socios préstamos de todos los socios

SELECT a1.nombre, a1.apellido, b1.id_prestamo, b1.fecha_prestamo
FROM socios AS a1
LEFT JOIN prestamos AS b1 ON a1.id_socio = b1.id_socio;

-- Mostrar libros que no han sido prestados

SELECT b1.titulo, a1.id_prestamo, a1.fecha_prestamo
FROM prestamos AS a1
RIGHT JOIN libros AS b1 ON a1.id_libro = b1.id_libro
WHERE a1.id_prestamo IS NULL;

-- Todos los socios y libros aun sin relación

SELECT a1.nombre AS socio, c1.titulo AS titulo_libro
FROM socios AS a1
FULL JOIN prestamos AS b1 ON a1.id_socio = b1.id_socio
FULL JOIN libros AS c1 ON b1.id_libro = c1.id_libro
ORDER BY socio;

-- Mostrar combinaciones posibles entre socios y libros

SELECT a1.nombre, b1.titulo
FROM socios AS a1
CROSS JOIN libros AS b1;

-- Socios que han leido de un mismo autor

SELECT a1.autor, c1.nombre AS socio
FROM libros AS a1
INNER JOIN prestamos AS b1 ON a1.id_libro = b1.id_libro
INNER JOIN socios AS c1 ON b1.id_socio = c1.id_socio
ORDER BY a1.autor;