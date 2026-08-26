-- Cláusula With

/*
Las CTE (Common Table Expressions) son consultas
temporales con un nombre que puede usarse dentro 
de otra consulta. Se definen usando la cláusula
WITH y permite hacer consultas organizadas
*/

WITH articulos_dos AS (
	SELECT * FROM tb_articulos
	WHERE codigo_ca = 2
)

SELECT * FROM articulos_dos;

/*
También es posible almacenar el resultado de 
consultas con funciones de agregación para usarse
luego en otra consulta
*/

WITH articulos_avg AS (
	SELECT codigo_ca, avg(codigo_at) AS promedio_codigo FROM tb_articulos
	GROUP BY codigo_ca
)

SELECT * FROM articulos_avg
WHERE promedio_codigo < 3;

/*
Por último, mencionar que también es posible incluir
JOIN dentro de las consultas de WITH con el
fin de tener una tabla más completa
*/


WITH articulos_categoria AS (
	SELECT a.codigo_at, a.descripcion_at, c.codigo_ca, c.descripcion_ca 
	FROM tb_articulos AS a
	INNER JOIN tb_categorias AS c ON a.codigo_ca = c.codigo_ca
)

SELECT * FROM articulos_categoria;