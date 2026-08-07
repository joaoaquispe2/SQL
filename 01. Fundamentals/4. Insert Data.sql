-- Insertar Datos

/*
Para rellenar datos de una Tabla podemos usar
View Data dando clic derecho en una Tabla en el 
Explorador de Objetos o usamos el comando 
INSERT INTO, indicando la tabla a rellenar.
*/

/*
Además usamos el comando VALUES seguido de las 
instancias entre () a ingresar, cada una con los 
atributos  correspondientes a las columnas. Usamos 
, para separar atribtuos e instancias
*/

INSERT INTO tb_categorias(codigo_ca, descripcion_ca)
VALUES (5, 'EXTRAS'),
       (6, 'FINALES');