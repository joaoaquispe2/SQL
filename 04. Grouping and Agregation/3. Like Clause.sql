-- Claúsula Like

/*
Al momento de buscar registros con WHERE
usamos condiciones, pero si queremos buscar
registros exactos (especiallmente en textos)
usamos la cláusula LIKE
*/

/*
Se tiene 2 operadores importantes
%: Representa 0, 1 o muchos caracteres
_: Representa 1 caracter
*/

SELECT * FROM tb_articulos
WHERE descripcion_at LIKE '%O%';     -- Contiene una 'O' mayúscula

SELECT * FROM tb_articulos
WHERE descripcion_at LIKE 'E%';      -- Contiene una 'E' mayúscula al comienzo

SELECT * FROM tb_articulos
WHERE descripcion_at LIKE '%i_a%';   -- Contiene una 'i', un carácter cualquiera y una 'a'

SELECT * FROM tb_articulos
WHERE descripcion_at NOT LIKE '%o%'; -- No contiene ninguna 'o'

-- Cláusula Ilike

/*
Funciona de la misma manera que LIKE pero
esta cláusula considera como iguales a un 
carácter en mayúscula y minúsucla
*/

SELECT * FROM tb_articulos
WHERE descripcion_at ILIKE '%o%';      -- Contiene alguna 'o' u 'O'

SELECT * FROM tb_articulos
WHERE descripcion_at NOT ILIKE 'o__%'; -- No contiene alguna 'o' u 'O' seguido de 2 caracteres