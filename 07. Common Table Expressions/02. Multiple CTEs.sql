-- Múltiples CTE

/*
Es posible definir varias CTE en una sola consulta, 
para ello separamos cada una de ellas con una coma.
Incluso, las CTE posteriores pueden usar las CTE
definidas anteriormente
*/

WITH articulos_categoria AS (
	SELECT a.codigo_at, a.descripcion_at, c.codigo_ca, c.descripcion_ca 
	FROM tb_articulos AS a
	INNER JOIN tb_categorias AS c ON a.codigo_ca = c.codigo_ca
),

articulos_categoria_dos AS (
	SELECT * FROM articulos_categoria
	WHERE codigo_ca = 2
)

SELECT * FROM articulos_categoria_dos;

/*
Las CTE premiten organizar de mejor manera las
consultas. Creando bloques pequeños que realizan
una actividad específica y permitiendo reutilizarlos
cuando sea necesario
*/

WITH promedio_codigo_at AS (
	SELECT avg(codigo_at) AS promedio FROM tb_articulos
)

SELECT * FROM tb_articulos
WHERE codigo_at >= (
	SELECT promedio FROM promedio_codigo_at)
ORDER BY codigo_at;