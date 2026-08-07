-- Cláusula Inner Join

/*
Para unir infromación de distintas tablas en una
consulta, usamos las llaves foráneas y usamos la 
cláusula INNER JOIN.
*/

/*
Seleccionamos las columnas deseadas de las tablas. 
Podemos darle un alias a las tablas para que sea más
sencillo. Luego el INNER JOIN indica las tablas a unir 
y luego de la palabra ON se coloca las columnas que 
deben considerarse iguales de cada tabla
*/

SELECT a1.codigo_at, a1.descripcion_at, a1.marca_at, b1.descripcion_um
FROM tb_articulos AS a1
INNER JOIN tb_unidad_medida AS b1 ON a1.codigo_um = b1.codigo_um;