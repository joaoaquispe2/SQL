-- Window Functions (Funciones de Ventana)

/*
Son funciones que realizan cálculos sobre un conjunto
de filaws relacionadas, sin agrupar resultados como si
lo hace GROUP BY. En este caso se mantienen las filas 
originales y se agrega una nueva columna con el resultado
*/

-- Cláusula OVER

/*
Las Window Functions siempre se utilizan con la
cláusula OVER, esta indica que se hará una operación
sin agrupar resultados. Se pueden usar todas las 
funciones de agregacion vistas
*/

SELECT *, avg(codigo_at) over() AS codigo_promedio FROM tb_articulos;

SELECT *, count(codigo_at) over() AS cantidad_registros FROM tb_articulos;
