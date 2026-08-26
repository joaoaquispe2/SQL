-- Cláusula Partition By

/*
Esta cláusula permite dividir el resultado en 
grupos o particionews y realizar el cálculo de la
función para cada grupo
*/

SELECT *, avg(codigo_at) over(PARTITION BY codigo_ca) AS promedio_ca FROM tb_articulos
ORDER BY codigo_at;