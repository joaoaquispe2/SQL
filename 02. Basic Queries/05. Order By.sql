-- Ordenamiento de Consultas

/*
Al momento de consultar los datos se puede ordenarlos de 
acuerdo a una columna específica, para esto usamos el
comando ORDER BY, seleccionando la columna por la cual
queremos ordenar
*/

SELECT * FROM tb_articulos 
ORDER BY descripcion_at;

/*
De manera predeterminada se ordenan los datos de
manera ascendente ASC. Para colocarlos de manera
descendente usamos DESC
*/

SELECT * FROM tb_articulos 
ORDER BY descripcion_at DESC;

/*
Puedes ordenar también colocando un número que 
representa la columna ubicada en la posición del número
especificado (en este caso descipcion_at)
*/

SELECT * FROM tb_articulos 
ORDER BY 2;