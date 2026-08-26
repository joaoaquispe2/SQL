-- Función Row Number

/*
Esta función permite asignar un número consecutivo
a cada fila; esta numeración siempre es única y 
comienza desde 1
*/

SELECT *, row_number() over(ORDER BY descripcion_at) AS orden_alfabetico 
FROM tb_articulos;

/*
Si es usa esta función junto con PARTITION BY, se 
tiene dos órdenes distintos, ambos comenzando en 1
*/

SELECT *, row_number() over(PARTITION BY codigo_ca ORDER BY descripcion_at) 
AS orden_alfabetico_ca FROM tb_articulos;