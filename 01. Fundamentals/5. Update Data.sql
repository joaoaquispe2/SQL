-- Actualizar Registros

/*
Para actualizar registros podemos dar clic
derecho en una Tabla, en View Data y cambiar el dato
deseado o usar el comando UPDATE, indicando el 
nombre de la tabla
*/

/*
Usamos a su vez el comando SET para indicar el valor 
o valores a cambiar; usualmente se usa el comando 
WHERE para indicar una condición que debe cumplir
la instancia en la que se quiere actualizar
*/

UPDATE tb_categorias SET descripcion_ca = 'VEHÍCULOS'
WHERE codigo_ca = 4;