-- Subconsultas

/*
Una subconsulta es una consulta dentro de otra consulta.
Se utiliza para obtener un resultado que será usado por
la consulta principal. Pueden devolver un valor, una fila,
varias filas o una tabla
*/

/*
Cuando la subconsulta devuelve un único valor,
puede utilizarse con operadores como =, >, <, 
>=, <= indicando que 
*/

SELECT * FROM tb_articulos
WHERE codigo_ca = (
    SELECT codigo_ca FROM tb_categorias
	WHERE descripcion_ca = 'HOGAR');

/*
Una subconsulta también puede utilizarse
como una tabla temporal dentro de FROM. Es 
obligatorio asignarle un alias.
*/

SELECT t.codigo_ca, t.promedio_codigo_at
FROM (
	SELECT codigo_ca, avg(codigo_at) AS promedio_codigo_at 
	FROM tb_articulos
	GROUP BY codigo_ca
) AS t;

/*
Una subconsulta puede utilizarse también en 
la cláusula SELECT para mostrar un valor adicional
en cada fila del resultado.
*/

SELECT codigo_ca,
       (
           SELECT avg(codigo_at)
           FROM tb_articulos
       ) AS promeido_codigo_at FROM tb_articulos;