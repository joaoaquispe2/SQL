-- Operador ANY

/*
ANY compara un valor con todos los valores
devueltos por la subconsulta. La condición
será verdadera si al menos uno de los valores
cumple la comparación.
*/

SELECT * FROM tb_articulos
WHERE codigo_at > ANY (
    SELECT codigo_ca
    FROM tb_categorias
    WHERE codigo_ca > 2);

-- Operador ALL

/*
ALL compara un valor con todos los valores
devueltos por la subconsulta. La condición será
verdadera únicamente si todos los valores cumplen
la comparación.
*/

SELECT * FROM tb_articulos
WHERE codigo_at > ALL (
    SELECT codigo_ca
    FROM tb_categorias
    WHERE codigo_ca < 4);