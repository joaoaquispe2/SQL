-- Funciones

/*
Las funciones en SQL actúan de forma similar de 
las funciones en lenguajes de programación. Permiten
realizar código reutilizable para diversas consultas
*/

/*
Se deben crear con CREATE y colocar el tipo de variable
que retornan con RETURNS. Dentro de dos $$ se coloca la 
función a realizar junto con BEGIN y END. Por último se 
coloca el lenguaje de la función con LANGUAGE
*/

CREATE FUNCTION saludo() RETURNS text AS 
$$
BEGIN
	RETURN 'Hola';
END
$$
LANGUAGE plpgsql;

SELECT saludo();

/*
Las funciones pueden tener parámetros y usarlos
en las consultas de la función, estos parámetros
se ingresan al momento de llamar a la función
*/

CREATE FUNCTION cuadrado(num int) RETURNS int AS 
$$
BEGIN
	RETURN num * num;
END
$$
LANGUAGE plpgsql;

SELECT cuadrado(8);

/*
El uso verdadero de estas funciones viene cuando se 
aplica con tablas de la base de datos, para ello se 
incluyen las tablas en las consultas dentro de la 
función
*/

/*
Se pueden declarar variables con DECLARE y para darle 
el valor deseado se usa INTO indicando que valor se 
debe asignar a esta variable
*/

CREATE FUNCTION descripcion(cod int) RETURNS text AS 
$$
DECLARE 
	descripcion text;
BEGIN	
	SELECT descripcion_ca INTO descripcion FROM tb_articulos AS a
	INNER JOIN tb_categorias AS c ON a.codigo_ca = c.codigo_ca;

	RETURN descripcion;
END
$$
LANGUAGE plpgsql;

SELECT descripcion(5);

/*
Para retronar tablas de funciones se coloca TABLE 
en el tipo de variable a retornar, indicando las 
columnas y los tipos de ellas. Además se coloca
RETURN QUERY indicando la consulta que se realizará
*/

CREATE FUNCTION mostrar_tabla() RETURNS TABLE(
	codigo int,
	descripcion character
) AS 
$$
BEGIN
	RETURN QUERY
	SELECT a.codigo_at, c.descripcion_ca FROM tb_articulos AS a
	INNER JOIN tb_categorias AS c ON a.codigo_ca = c.codigo_ca;
END
$$
LANGUAGE plpgsql;

SELECT * FROM mostrar_tabla();