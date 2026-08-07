-- Filtro Distinct

/*
Para realizar búsquedas en las que no quieres
que se repitan valores puedes usar el filtro
DISTINCT luego del comando SELECT
*/

SELECT DISTINCT descripcion_um FROM tb_unidad_medida
WHERE codigo_um >=3;

/*
Esto devolverá solo los valores diferentes que 
encuentre en la tabla
*/