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

/*
F. Split_part
Divide una cadena de texto de acuerdo a un separador
indicado, luego puedes obtener uno de las partes
de acuerdo a un índice
*/

SELECT *, split_part(marca_at, ' ', 2) AS marca_dos FROM tb_articulos;

/*
G. String_to_array
Convierte una cadena de texto en un array en donde
cada elemento es una palabra que se separó por un 
delimitador predeterminado
*/

SELECT *, string_to_array(marca_at, ' ') AS marca_dos FROM tb_articulos;

/*
H. Unnest
Función muy poderosa que permite convertir los elementos 
de un array en un nuevo registro para una tabla; las demás 
columnas permanecen igual con los mismos elementos
*/

SELECT *, unnest(string_to_array(marca_at, ' ')) AS marca_dos FROM tb_articulos;