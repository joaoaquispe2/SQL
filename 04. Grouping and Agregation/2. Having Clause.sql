-- Cláusula Having

/*
Los grupos que se generan con la cláusula 
GROUP BY también se pueden filtrar de manera
similar a los registros con WHERE. Para ello
usamos la cláusula HAVING con una condición
*/

SELECT codigo_ca, sum(codigo_at), avg(codigo_at) FROM tb_articulos
GROUP BY codigo_ca 
HAVING sum(codigo_ca) >= 7;

/*
Se observa que es muy similar a WHERE, pero
la diferencia radica que sirve para filtrar
grupos; por lo que, se puede usar funciones
de agregación
*/

