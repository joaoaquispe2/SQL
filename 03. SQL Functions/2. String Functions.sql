-- Funciones de Texto

/*
A. Char Length
Permite contar la cantidad de caracteres
en una cadena de texto. Se debe usar con
registros de tipo texto
*/

SELECT char_length(descripcion_at) FROM tb_articulos;

/*
B. Upper y Lower
Convierte una cadena de caracteres a 
mayúsculas o minúsuculas
*/

SELECT upper(descripcion_at) FROM tb_articulos;

SELECT lower(descripcion_at) FROM tb_articulos;

/*
C. Trim
Permite eliminar una subcadena de caracteres
dentro de cadena más grande. Se puede usar de 
tres formas: leading (eliminar al inicio), 
trailing (eliminar al final), both (ambos)
*/

SELECT trim(trailing ' ' from marca_at) FROM tb_articulos;

/*
D. Concat
Permite concatenar cadenas de caracteres.
Se puede usar con varias columnas, pero 
también añadir texto propio entre ''
*/

SELECT concat(trim(trailing ' ' from marca_at), ' ',descripcion_at) FROM tb_articulos;

/*
E. Substring
Permite extraer una subcadena de caracteres
de una cadena más grande. Se debe colocar
el carácter de inicio el largo de la  subcadena
*/

SELECT substring(descripcion_at from 1 for 5) FROM tb_articulos;