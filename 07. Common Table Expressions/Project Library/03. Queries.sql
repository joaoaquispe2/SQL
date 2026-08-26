-- Todos los clientes de lima

WITH clientes_lima AS (
	SELECT * FROM clientes
	WHERE ciudad = 'Lima'
)

SELECT * FROM clientes_lima;

-- Todos los libros de precio superior a 100

WITH libros_caros AS (
	SELECT * FROM libros
	WHERE precio >= 100
)

SELECT * FROM libros_caros
ORDER BY precio;

-- Precio promedio por categoria

WITH precio_categoria AS (
	SELECT categoria, avg(precio) AS precio_promedio FROM libros
	GROUP BY categoria
)

SELECT * FROM precio_categoria
ORDER BY precio_promedio;

-- Clientes con más de 3 préstamos

WITH prestamos_cliente AS (
	SELECT c.nombre, count(*) AS cantidad_prestamos FROM clientes AS c
	INNER JOIN prestamos AS p ON c.id_cliente = p.id_cliente
	GROUP BY nombre
)

SELECT * FROM prestamos_cliente
WHERE cantidad_prestamos > 3;

-- Categorías cuyo precio es mayor al promedio general

WITH promedio AS (
	SELECT avg(precio) AS promedio_general FROM libros
)

SELECT categoria, avg(precio) AS precio_promedio FROM libros
WHERE precio >= (
	SELECT promedio_general FROM promedio
)
GROUP BY categoria
ORDER BY precio_promedio;

-- Cantidad de préstamos hechos por clientes de lima

WITH clientes_lima AS (
	SELECT * FROM clientes
	WHERE ciudad = 'Lima'
),
prestamos_clientes_lima AS (
	SELECT c.nombre, count(*) AS cantidad_prestamos FROM clientes_lima AS c
	INNER JOIN prestamos AS p ON c.id_cliente = p.id_cliente
	GROUP BY nombre
)

SELECT * FROM prestamos_clientes_lima
ORDER BY nombre;

-- Cantidad de libros devueltos por cada cliente

WITH prestamos_devueltos AS (
	SELECT * FROM prestamos
	WHERE estado = 'Devuelto'
),
cantidad_devueltos_cliente AS (
	SELECT c.nombre, count(*) AS cantidad_devueltos FROM clientes AS c
	INNER JOIN prestamos_devueltos AS p ON c.id_cliente = p.id_cliente
	GROUP BY nombre
)

SELECT * FROM cantidad_devueltos_cliente
ORDER BY cantidad_devueltos;

-- Clientes que no realizaron préstamos

WITH clientes_con_prestamos AS (
	SELECT DISTINCT c.id_cliente FROM clientes AS c
	INNER JOIN prestamos AS p ON c.id_cliente = p.id_cliente
	ORDER BY c.id_cliente
)

SELECT * FROM clientes
WHERE id_cliente NOT IN (
	SELECT id_cliente FROM clientes_con_prestamos
);

-- Clientes con al menos un préstamo retrasado

WITH prestamos_retrasados AS (
	SELECT * FROM prestamos
	WHERE estado = 'Retrasado'
)

SELECT * FROM clientes AS c
WHERE EXISTS (
	SELECT 1 FROM prestamos_retrasados AS pr
	WHERE c.id_cliente = pr.id_cliente
)
