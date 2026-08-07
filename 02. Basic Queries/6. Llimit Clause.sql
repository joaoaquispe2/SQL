-- Cláusula Limit

/*
Si se quiere tener un límite de registros mostrados
se usa la claúsula LIMIT, indicando el número de 
registros a querer ver
*/

SELECT * FROM tb_articulos
LIMIT 2;

-- Cláusula Top

/*
Dentro de PostgreSQL no existe una función que 
permita mostrar un top de registros, para ello usamos 
la claúsula LIMIT indicando cuántos registros
queremos mostrar y usando ORDER BY para ordenarlos
*/

SELECT * FROM tb_articulos
ORDER BY codigo_at
LIMIT 3;