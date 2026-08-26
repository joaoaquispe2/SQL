-- Cláusula Full Join

/*
Esta cláusula es una combinación de LEFT JOIN
y RIGHT JOIN pues permite ver el consolidado de 
ambas tablas, incluso si de los valores que no se 
encuentren, mostrando nulos
*/

SELECT *
FROM tb_unidad_medida AS a1
FULL JOIN tb_categorias AS b1 ON a1.codigo_um = b1.codigo_ca;