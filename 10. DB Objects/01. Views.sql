-- Vistas

/*
Las vistas son tablas no temporales que se guardan
y se comportan como si fuera una tabla. Ayudan cuando
se requiere realizar una consulta completa varias veces.
Se crean con CREATE
*/

CREATE VIEW articulo_categoria AS 
	SELECT a.codigo_at, c.descripcion_ca FROM tb_articulos AS a
	INNER JOIN tb_categorias AS c 
	ON a.codigo_ca = c.codigo_ca;

/*
Luego de ello puedes usarla normalmente con la
cláusula SELECT y aplicarla en donde desees
*/

SELECT * FROM articulo_categoria;

/*
Para modificar una vista debes usar CREATE OR REPLACE
y colocar el nombre de la vista que deseas cambiar.
Para eliminarla usas el clásico DROP
*/

CREATE OR REPLACE VIEW articulo_categoria AS 
	SELECT a.codigo_at, c.codigo_ca, c.descripcion_ca FROM tb_articulos AS a
	INNER JOIN tb_categorias AS c 
	ON a.codigo_ca = c.codigo_ca;


DROP VIEW articulo_categoria;
