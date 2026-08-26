-- Estrucutra CASE 

/*
Esta estructura de control permite evaluar un valor
y devolver un valor diferente dependiendo de este
valor, de esta manera generando distintos casos
*/

/*
Se usa en sentencias SELECT para generar nuevas 
columnas depenediendo de los valores. Se abre con
CASE y se cierra con END; cada caso comienza con 
WHEN y el valor a colocar va luego de THEN
*/

SELECT *, CASE
	WHEN codigo_ca = 2 THEN 'Dos'
	WHEN codigo_ca = 1 THEN 'Uno'
	END AS codigo_texto
FROM tb_articulos
ORDER BY codigo_at;

/*
Se puede usar la palabra clave ELSE para indicar
un valor por defecto en caso no se cumpla ninguna 
condición
*/


SELECT *, CASE
	WHEN codigo_ca = 2 THEN 'Dos'
	WHEN codigo_ca = 1 THEN 'Uno'
	ELSE 'Ninguno'
	END AS codigo_texto
FROM tb_articulos
ORDER BY codigo_at;

/*
Esta estructura también puede usarse dentro de 
funciones de agregación y se permite realizar cálculos
matemáticos de nuevas columnas condicionales
*/

SELECT sum(CASE WHEN codigo_ca = 2 THEN 1 ELSE 0 END) FROM tb_articulos;