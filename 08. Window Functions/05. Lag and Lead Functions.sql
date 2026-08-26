-- Función Lag

/*
Esta función permite obtener el valor de una fila
anterior de la fila que indiques. Se usa para comparar
filas consecutivas
*/

SELECT *, lag(codigo_at) over(ORDER BY codigo_at) AS codigo_anterior FROM tb_articulos;

-- Función Lead

/*
Al contrario de la función LAG, esta permite obtener
el valor de una fila posterior a la indicada. Útil para
obtener órdenes de registros
*/

SELECT *, lead(codigo_at) over(ORDER BY codigo_at) AS codigo_posterior FROM tb_articulos;