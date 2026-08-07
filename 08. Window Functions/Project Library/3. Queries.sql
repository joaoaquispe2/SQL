SELECT * FROM prestamos;
SELECT * FROM libros;
SELECT * FROM clientes;

-- Libros junto con el precio promedio

SELECT *, avg(precio) over() AS precio_promedio FROM libros;

-- Préstamos junto con el total de préstamos

SELECT *, count(*) over() AS cantidad_prestamos FROM prestamos;

-- Libros con precio promedio de su categoría

SELECT *, avg(precio) over(PARTITION BY categoria) AS precio_promedio_ca
FROM libros
ORDER BY id_libro;

-- Préstamos junto con la cantidad de préstamos realizados por ese cliente

SELECT *, count(*) over(PARTITION BY id_cliente) AS prestamos_cliente FROM prestamos;

-- Libros numerados por precio

SELECT *, row_number() over(ORDER BY precio) AS orden_precio FROM libros;

-- Libros más caros de cada categoría

WITH libros_orden AS (
	SELECT *, row_number() over(PARTITION BY categoria ORDER BY precio DESC) 
	AS orden_precio_ca 
	FROM libros
)

SELECT * FROM libros_orden
WHERE orden_precio_ca = 1;

-- Préstamo más reciente de cada cliente

WITH prestamos_orden AS (
	SELECT *, row_number() over(PARTITION BY id_cliente ORDER BY fecha_prestamo DESC) 
	AS orden_prestamos_fecha
	FROM prestamos
)

SELECT * FROM prestamos_orden
WHERE orden_prestamos_fecha = 1;

-- Top 3 libros más caros de cada categoría

WITH libros_orden AS (
	SELECT *, rank() over(PARTITION BY categoria ORDER BY precio DESC) 
	AS orden_precio_ca 
	FROM libros
)

SELECT * FROM libros_orden
WHERE orden_precio_ca <= 3;

-- Ranking de categorías según precio promedio

WITH categorias AS (
	SELECT DISTINCT categoria, avg(precio) over(PARTITION BY categoria) 
	AS precio_promedio_ca
	FROM libros
)

SELECT *, dense_rank() over(ORDER BY precio_promedio_ca) AS ranking FROM categorias;

-- Prestamos junto con el libro prestado anteriormente por el mismo cliente

SELECT *, lag(id_libro) over(PARTITION BY id_cliente ORDER BY fecha_prestamo) 
AS libro_anterior
FROM prestamos
ORDER BY id_cliente, fecha_prestamo;

-- Aumento de precio respecto al siguiente libro 

SELECT *, lead(precio) over(ORDER BY precio) - precio AS aumento_precio FROM libros;

-- Diferencia de días hasta el siguiente préstamo del mismo cliente

SELECT *, lead(fecha_prestamo) over(PARTITION BY id_cliente 
		  ORDER BY fecha_prestamo) - fecha_prestamo
AS dias_hasta_sig
FROM prestamos;

-- Clientes junto con cantidad de préstamos y ranking denso

WITH prestamos_cliente AS (
	SELECT c.nombre, count(*) AS cantidad_prestamos FROM clientes AS c
	INNER JOIN prestamos AS p ON c.id_cliente = p.id_cliente
	GROUP BY c.nombre
)

SELECT *, dense_rank() over(ORDER BY cantidad_prestamos DESC) AS ranking
FROM prestamos_cliente;