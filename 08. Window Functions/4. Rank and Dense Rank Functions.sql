-- Función Rank

/*
Esta función permite asignar una posición según un
orden, como un ranking, pero en este caso de haber 
empate, los registros comparten la misma posición y
se omiten números
*/

SELECT *, rank() over(ORDER BY codigo_ca) AS ranking FROM tb_articulos;

-- Función Dense Rank

/*
Función similar a RANK, pero en este caso de haber
empates, los registros comparten la misma posición 
sin omitir los siguientes números
*/

SELECT *, dense_rank() over(ORDER BY codigo_ca) AS ranking FROM tb_articulos;