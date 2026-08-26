-- Crear Tabla

/*
Para crear tablas podemos dar clic derecho en 
Tables desde el explorador de Objetos o usar el 
comando CREATE TABLE.
*/

/* 
Además del nombre de la tabla debes colocar el 
nombre de las columnas (campos) separados por ,
y los tipos de cada campo
*/

CREATE TABLE tb_usuarios(
codigo_ca int,
descripcion varchar(30)
);

-- Eliminar Tabla

/*
Para eliminar una Tabla puedes dar clic derecho
en la Tabla deseada o usar el comando DROP TABLE
*/

DROP TABLE tb_usuarios;