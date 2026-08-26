-- Alterar Tabla

/*
Las tablas pueden sufrir algunas alteraciones
gracias al comando ALTER se puede añadir columnas,
eliminarlas, cambiar tipo de columna o renombrarla
*/

/*
Para añadir una columna usamos el comando ALTER,
seleccionando la tabla deseada y usamos ADD especificando
el nombre de la columna y su tipo
*/

ALTER TABLE tb_articulos ADD email VARCHAR(100);

/*
Para eliminar una columna usamos ALTER seguido del
comando DROP indicando el nombre de la columna deseada
*/

ALTER TABLE tb_articulos DROP email;

/*
Para modificar el tipo de una columna usamos
un conjunto de dos ALTER seelccionando la columna y
colocando el nuevo tipo con TYPE
*/

ALTER TABLE tb_articulos ALTER COLUMN marca_at TYPE CHAR(35);

/*
Para renombrar una columna usamos ALTER seguido del
comando RENAME, especificas la columna y luego colocas 
TO y el nombre nuevo que quieres definir
*/

ALTER TABLE tb_articulos RENAME COLUMN descripcion_at TO descr_at;

ALTER TABLE tb_articulos RENAME COLUMN descr_at TO descripcion_at;


ALTER TABLE tb_articulos ADD marca_at VARCHAR(35);