-- Cláusula Right Join

/*
Similar al LEFT JOIN, pero en este caso
permite ver todo el contenido de la tabla 
de la derecha. Esto se realiza así no se
encuentre un valor de concordancia para ambas 
columnas, mostrando valores nulos en su lugar
*/

SELECT *
FROM tb_articulos AS a1
RIGHT JOIN tb_categorias AS b1 ON a1.codigo_ca = b1.codigo_ca;