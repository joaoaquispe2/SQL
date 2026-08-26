-- Estructura If

/* 
Esta estructura se usa mucho en lógica estrucutrada como
funciones, triggers o procedimientos almacenados. Se usa
igual que un bloque IF normal colocando THEN para indicar
la acción a realizar en caso se cumpla la condición
*/

DO
$$
DECLARE
	stock_actual integer = 25;
BEGIN
	IF stock_actual > 20 THEN
		RAISE NOTICE 'Stock Suficiente';
	END IF;
END
$$

/* 
De igual manera se puede añadir las estrucutras
ELSIF para añadir más condiciones o ELSE para 
generar un valor por defecto en caso de cero 
coincidencias
*/

DO
$$
DECLARE
	stock_actual integer = 12;
BEGIN
	IF stock_actual > 20 THEN
		RAISE NOTICE 'Stock Suficiente';
	ELSIF stock_actual BETWEEN 1 AND 20 THEN
		RAISE NOTICE 'Stock crítico, necesita reabastecimiento';
	ELSE 
		RAISE NOTICE 'Sin existencias';
	END IF;
END
$$