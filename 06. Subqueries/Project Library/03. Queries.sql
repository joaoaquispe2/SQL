-- Cliente que realizó el préstamo N°15

SELECT * FROM clientes
WHERE id_cliente = (
	SELECT id_cliente FROM prestamos
	WHERE id_prestamo = 15);

-- Clientes registrados el mismo mes del primer cliente registrado

SELECT * FROM clientes
WHERE extract(month from fecha_registro) = (
	SELECT extract(month from fecha_registro) FROM clientes
	WHERE id_cliente = 1);

-- Libros con estado prestado

SELECT * FROM libros
WHERE id_libro IN (
	SELECT id_libro FROM prestamos
	WHERE estado = 'Prestado');

-- Clientes con al menos un préstamo

SELECT * FROM clientes
WHERE id_cliente IN (
	SELECT id_cliente FROM prestamos);

-- Clientes que no han realizado préstamos

SELECT * FROM clientes
WHERE id_cliente NOT IN (
	SELECT id_cliente FROM prestamos);

-- Clientes que tiene un préstamo activo

SELECT * FROM clientes AS c
WHERE EXISTS(
	SELECT 1 FROM prestamos AS p
	WHERE estado = 'Prestado' AND c.id_cliente = p.id_cliente);

-- Clientes que nunca pidieron libros de fantasía

SELECT * FROM clientes AS c
WHERE NOT EXISTS(
	SELECT 1 FROM prestamos AS p
	INNER JOIN libros AS l ON p.id_libro = l.id_libro
	WHERE c.id_cliente = p.id_cliente AND l.categoria = 'Fantasia');

-- Libros cuyo precio es mayor que un libro de tecnología

SELECT * FROM libros
WHERE precio > ANY (
	SELECT precio FROM libros
	WHERE categoria = 'Tecnologia');

-- Libros más caros que cualquier libro de historia

SELECT * FROM libros
WHERE precio > ALL (
	SELECT precio FROM libros
	WHERE categoria = 'Historia');

-- Libros cuyo precio es mayor al promedio

SELECT *, (SELECT avg(precio) FROM libros) AS precio_promedio FROM libros
WHERE precio > (
	SELECT avg(precio) FROM libros);

-- Clientes con la mayor cantidad de préstamos

SELECT * FROM clientes AS c
WHERE (
	SELECT count(*) FROM prestamos AS p
	WHERE (c.id_cliente = p.id_cliente)) = 
	(SELECT max(contador) FROM (
								SELECT count(*) AS contador FROM prestamos
								GROUP BY id_cliente));
