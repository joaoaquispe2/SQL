Select * from clientes;
select * from pedidos;
select * from detalle_pedido;
select * from productos;

-- Índices

-- Índice por nombre producto
CREATE INDEX idx_nombre ON productos(nombre);

-- Índice por precio producto
CREATE INDEX idx_precio ON productos(precio);

-- Índice por código cliente en pedidos
CREATE INDEX idx_cliente ON pedidos(id_cliente);

-- Índice por fecha de pedido
CREATE INDEX idx_fecha ON pedidos(fecha_pedido);

-- Índice pro email cliente
CREATE INDEX idx_email ON clientes(email);

-- Views

-- Detalle de venta, nombre cliente y monto total

CREATE OR REPLACE VIEW vw_detalle_ventas AS
	WITH total_pedido AS (
		SELECT id_pedido, sum(precio_unitario * cantidad) AS total FROM detalle_pedido
		GROUP BY id_pedido
		ORDER BY id_pedido
	)

	SELECT p.id_pedido, c.nombre AS nombre_cliente, p.fecha_pedido::date, t.total, p.estado 
	FROM pedidos AS p
	INNER JOIN clientes AS c ON p.id_cliente = c.id_cliente
	INNER JOIN total_pedido AS t ON p.id_pedido = t.id_pedido;

SELECT * FROM vw_detalle_ventas;

-- Vista de productos con stock bajo

CREATE OR REPLACE VIEW vw_prod_stock_bajo AS
	SELECT id_producto, nombre, precio, stock FROM productos
	WHERE stock < 10;

-- Vista ventas por cliente

CREATE OR REPLACE VIEW vw_ventas_cliente AS
	WITH pedidos_cliente AS (
		SELECT id_cliente, count(*) AS pedidos_cliente FROM pedidos
		GROUP BY id_cliente
		ORDER BY id_cliente
	),  
	gasto_cliente AS (
		SELECT c.id_cliente, total AS total_gastado FROM clientes as c
		INNER JOIN vw_detalle_ventas as v ON c.nombre = v.nombre
	)
	
	SELECT c.id_cliente, c.nombre, pc.pedidos_cliente, total_gastado FROM clientes AS c
	INNER JOIN pedidos_cliente AS pc ON c.id_cliente = pc.id_cliente
	INNER JOIN gasto_cliente AS gc ON c.id_cliente = gc.id_cliente;

SELECT * FROM vw_ventas_cliente;

-- Funciones

-- Calcular total de un pedido

CREATE FUNCTION calcular_total_pedido(id_ped int) RETURNS float AS
$$
DECLARE
	total_ped float;
BEGIN
	SELECT total INTO total_ped FROM vw_detalle_ventas
	WHERE id_pedido = id_ped;

	RETURN total_ped;
END 
$$
LANGUAGE plpgsql;

SELECT calcular_total_pedido(1);


-- Calcular stock producto

CREATE FUNCTION calcular_stock(id_prod int) RETURNS int AS
$$
DECLARE
	stock_prod int;
BEGIN
	SELECT stock INTO stock_prod FROM productos
	WHERE id_producto = id_prod;

	RETURN stock_prod;
END
$$
LANGUAGE plpgsql;

SELECT calcular_stock(12);

-- Triggers

CREATE FUNCTION descontar_stock() RETURNS TRIGGER AS
$$
BEGIN 
	UPDATE productos SET stock = stock - NEW.cantidad
	WHERE id_producto = NEW.id_producto;

	RETURN NEW;
END
$$
LANGUAGE plpgsql;

CREATE TRIGGER trg_stock
AFTER INSERT ON detalle_pedido
FOR EACH ROW
EXECUTE FUNCTION descontar_stock();

SELECT nombre, stock FROM productos 
WHERE id_producto = 3;

INSERT INTO detalle_pedido(id_pedido, id_producto, cantidad, precio_unitario)
VALUES (5, 3, 4, 49.90);