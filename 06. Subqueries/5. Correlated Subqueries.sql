-- Subconsulta Correlacionada

/*
Una subconsulta correlacionada depende de 
los valores de la consulta principal. Se 
ejecuta una vez por cada fila que
procesa la consulta externa.
*/

SELECT * FROM tb_categorias AS c
WHERE (
    SELECT COUNT(*)
    FROM tb_articulos AS p
    WHERE p.codigo_ca = c.codigo_ca) > 1;