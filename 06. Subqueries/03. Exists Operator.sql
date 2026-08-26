-- Operador Exists

/*
El operador EXISTS verifica si la subconsulta
devuelve al menos un registro. No compara
valores, solamente verifica la existencia de filas.
*/

SELECT *
FROM tb_categorias AS c
WHERE EXISTS (
    SELECT 1
    FROM tb_articulos AS p
    WHERE p.codigo_ca = c.codigo_ca);
	
/*
Por otro lado, NOT EXISTS verifica que la subconsulta 
no devuelva ningún registro. Se utiliza para encontrar 
registros que no tienen relación con otra tabla.
*/

SELECT *
FROM tb_categorias AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM tb_articulos AS p
    WHERE p.codigo_ca = c.codigo_ca);