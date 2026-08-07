-- Cláusula Where

/*
Para realizar búsquedas con condiciones puedes
usar la cláusula WHERE, luego de una búsqueda con 
SELECT, permitiendo indicar una condición requerida
*/

SELECT * FROM tb_unidad_medida
WHERE codigo_um >=3;

/*
Puedes buscar con valores específicos
de las columnas usando la palabra clave
IN, indicando los valores exactos que 
quieres buscar
*/

SELECT * FROM tb_unidad_medida
WHERE codigo_um IN(2, 4);

/*
También se puede buscar de acuerdo a si no
se cumple una condicion la cláusula WHERE NOT
*/

SELECT * FROM tb_unidad_medida
WHERE NOT codigo_um < 5;

/*
Se puede usar varias condiciones dentro de la
clausula Where, para esto usamos operadores
lógicos vistos anteriormente
*/

SELECT * FROM tb_unidad_medida
WHERE codigo_um < 5 AND codigo_um > 2;