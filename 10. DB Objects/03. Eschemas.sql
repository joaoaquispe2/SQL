-- Esquemas

/*
Un esquema actúa como una carpeta dentro de la base de
datos; en entornos reales sirve para organizar las 
tablas y otros objetos y restringir el acceso de 
usuarios a ciertos entornos.
*/

/*
Para crear un esquema usamos CREATE. En entornos
reales puedes asignar una autorización a un usuario
con AUTORIZATION
*/

CREATE SCHEMA ventas;

CREATE SCHEMA rrhh AUTHORIZATION user3;

/*
Para crear una tabla en un esquema debemos colocar 
el nombre del esquema antes de el nombre de la tabla
*/

CREATE TABLE ventas.cliente (
	id_cliente serial PRIMARY KEY,
	nombre varchar(100),
	email varchar(150)
);

CREATE TABLE ventas.productos (
	id_pedido serial PRIMARY KEY,
	id_cliente int REFERENCES ventas.cliente(id_cliente),
	fecha date
);

/*
Para usar una tabla de un esquema de igual manera
colocamos el nombre del esquema antes. Esto debido
a que pueden existir tablas con el mismo nombre
en distintos esquemas
*/

SELECT * FROM ventas.cliente;

/*
Para eliminar un esquema usamos DROP y el nombre
del esquema que queremos eliminar; recordemos que
al eliminar también se eliminará las tablas 
internas, por ello se usa CASCAD
*/

DROP SCHEMA ventas CASCADE;
