-- Triggers

/*
Los Triggers son funciones que se realizan cuando
ocurre un evento en la base de datos por ejemplo 
INSERT, UPDATE o DELETE. Primero se debe crear una
funcion que retorne un TRIGGER
*/

CREATE FUNCTION registrar_cambio() RETURNS TRIGGER AS
$$
BEGIN 
	INSERT INTO historial_at(codigo_at, codigo_ca_antiguo, codigo_ca_nuevo)
	VALUES(OLD.codigo_at, OLD.codigo_ca, NEW.codigo_ca);
	
	RETURN NEW;
END
$$
LANGUAGE plpgsql;

/*
Luego se crea el Trigger, indicando cuando sucederá 
AFTER o BEFORE del evento; indicar la tabla que se 
modifica en el evento y por último indicar que 
función se realizará con EXECTUE. Se coloca FOR EACH
ROW indicando que se hará para cada cambio realizado
*/

CREATE TRIGGER trg_historial
AFTER UPDATE ON tb_articulos
FOR EACH ROW
EXECUTE FUNCTION registrar_cambio();

UPDATE tb_articulos SET codigo_ca = 3
WHERE codigo_at = 5;