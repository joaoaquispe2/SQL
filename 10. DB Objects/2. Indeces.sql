-- Índices

/*
Los índices permiten realizar consultas más efectivas
pues en lugar de realizar una búsqueda en todas las filas
se accede a un índice cuando se tiene una consulta que lo
usa. Se crean con CREATE
*/

CREATE INDEX idx_articulo ON tb_articulos(codigo_at);

/*
Ahora cuando se realice un SELECT usando como condiciones
el codigo del artículo, se optimizará la búsqueda interna.
*/

SELECT * FROM tb_articulos
WHERE codigo_at = 4;

/*
Para eliminar un índice se usa el clásico DROP. No 
existe consulta para modificar un índice por lo que
debes eliminarlo y crear otro nuevo
*/

DROP INDEX idx_articulo;