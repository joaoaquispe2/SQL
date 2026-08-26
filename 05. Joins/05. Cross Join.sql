-- Cláusula Cross Join

/*
Esta cláusula permite ver todos los resultados
posibles de las combinaciones de ambas tablas, por
ello no se tiene ninguna condición. Actúa como
una unión matricial
*/

SELECT *
FROM tb_unidad_medida
CROSS JOIN tb_categorias;