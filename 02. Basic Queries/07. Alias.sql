-- Alias

/*
Los alias son nombres temporales que se le dan a 
las Tablas o Campos de Tablas para facilitar las 
búsquedas o trabajo con ellos. Usamos el comando AS
indicando el nombre que queremos para la columna
*/

SELECT codigo_um AS codigo, descripcion_um As descripcion FROM tb_unidad_medida;

/*
Los Alias solo se mostrarán dentro de la consulta
en la que fueron definidos
*/