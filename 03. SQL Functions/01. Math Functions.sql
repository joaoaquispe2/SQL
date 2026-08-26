-- Funciones Matemáticas

/*
A. Count
Permite contar la cantidad de elementos 
que se deseen como cantidad de registros
en un tabla. Se puede usar también condiciones
con la claúsula WHERE
*/

SELECT count(*) FROM tb_articulos;

SELECT count(*) FROM tb_articulos
WHERE codigo_at > 2;

/*
B. Sum
Permite sumar todos los elementos de 
registros en la tabla. Se debe hacer con
columnas de registros numéricos para evitar
errores
*/

SELECT sum(codigo_at) FROM tb_articulos;

/*
C. Average
Permite calcular el promedio de los
registros en la tabla. De igual manera
se busca hacer con registros numéricos.
*/

SELECT avg(codigo_ca) FROM tb_articulos;

/*
D. Max y Min
Permite obtener el menor o mayor valor
de una columna de registros. 
*/

SELECT min(codigo_at) FROM tb_articulos;

SELECT max(codigo_at) FROM tb_articulos;