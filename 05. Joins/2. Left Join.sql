-- Cláusula Left Join

/*
Similar al INNER JOIN, pero en este caso
permite ver todo el contenido de la tabla 
de la izquierda. Esto se realiza así no se
encuentre un valor de concordancia para ambas 
columnas, mostrando valores nulos en su lugar
*/

SELECT *
FROM tb_unidad_medida AS a1
LEFT JOIN tb_articulos AS b1 ON a1.codigo_um = b1.codigo_um;