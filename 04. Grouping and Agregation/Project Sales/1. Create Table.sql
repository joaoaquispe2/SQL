CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    cliente VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    producto VARCHAR(100) NOT NULL,
    vendedor VARCHAR(100) NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL
);

DROP TABLE ventas;