-- Operador In

/*
El operador IN se utiliza cuando la subconsulta
devuelve varios valores. La condición será verdadera
si el valor existe dentro del conjunto devuelto por
la subconsulta.
*/

SELECT codigo_ca FROM tb_categorias
WHERE codigo_ca IN (
    SELECT codigo_ca
    FROM tb_articulos);

/*
El operador NOT IN selecciona los registros cuyo
valor no se encuentra dentro del resultado de
la subconsulta.
*/

SELECT codigo_ca FROM tb_categorias
WHERE codigo_ca NOT IN (
    SELECT codigo_ca
    FROM tb_articulos);