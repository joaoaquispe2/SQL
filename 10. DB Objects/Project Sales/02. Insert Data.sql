INSERT INTO clientes 
    (nombre, apellido, email, telefono)
VALUES
    ('Juan', 'Pérez', 'juan.perez@gmail.com', '987654321'),
    ('María', 'Gómez', 'maria.gomez@gmail.com', '986543210'),
    ('Carlos', 'Ramírez', 'carlos.ramirez@gmail.com', '985432109'),
    ('Ana', 'Torres', 'ana.torres@gmail.com', '984321098'),
    ('Luis', 'Flores', 'luis.flores@gmail.com', '983210987'),
    ('Sofía', 'Castro', 'sofia.castro@gmail.com', '982109876'),
    ('Diego', 'Vargas', 'diego.vargas@gmail.com', '981098765'),
    ('Valeria', 'Mendoza', 'valeria.mendoza@gmail.com', '980987654'),
    ('Andrés', 'Rojas', 'andres.rojas@gmail.com', '979876543'),
    ('Camila', 'Navarro', 'camila.navarro@gmail.com', '978765432'),
    ('Miguel', 'Herrera', 'miguel.herrera@gmail.com', '977654321'),
    ('Daniela', 'Sánchez', 'daniela.sanchez@gmail.com', '976543210'),
    ('Fernando', 'Medina', 'fernando.medina@gmail.com', '975432109'),
    ('Lucía', 'Paredes', 'lucia.paredes@gmail.com', '974321098'),
    ('Jorge', 'Quispe', 'jorge.quispe@gmail.com', '973210987');

INSERT INTO productos
    (nombre, descripcion, precio, stock)
VALUES
    ('Laptop Lenovo IdeaPad 3', 
     'Laptop de 15.6 pulgadas con 8GB de RAM y 512GB SSD', 
     1899.90, 15),

    ('Laptop HP Pavilion', 
     'Laptop de 15.6 pulgadas con 16GB de RAM y 512GB SSD', 
     2499.90, 10),

    ('Mouse Logitech M185', 
     'Mouse inalámbrico compacto', 
     49.90, 50),

    ('Teclado Logitech K380', 
     'Teclado inalámbrico compacto', 
     129.90, 30),

    ('Monitor LG 24 pulgadas', 
     'Monitor Full HD de 24 pulgadas', 
     699.90, 12),

    ('Monitor Samsung 27 pulgadas', 
     'Monitor Full HD de 27 pulgadas', 
     999.90, 8),

    ('Audífonos Sony WH-CH520', 
     'Audífonos inalámbricos Bluetooth', 
     199.90, 25),

    ('Webcam Logitech C920', 
     'Cámara web Full HD para videollamadas', 
     299.90, 7),

    ('Disco SSD Kingston 1TB', 
     'Unidad SSD interna de 1TB', 
     359.90, 20),

    ('Memoria RAM Kingston 16GB', 
     'Memoria RAM DDR4 de 16GB', 
     189.90, 18),

    ('USB Kingston 64GB', 
     'Memoria USB 3.0 de 64GB', 
     39.90, 60),

    ('Hub USB-C', 
     'Adaptador USB-C con múltiples puertos', 
     119.90, 22),

    ('Cargador USB-C 65W', 
     'Cargador rápido USB-C de 65W', 
     149.90, 16),

    ('Tablet Samsung Galaxy Tab A9', 
     'Tablet de 8.7 pulgadas con 64GB de almacenamiento', 
     699.90, 9),

    ('Smartphone Xiaomi Redmi Note 13', 
     'Smartphone con 8GB de RAM y 256GB de almacenamiento', 
     999.90, 14);

INSERT INTO pedidos
    (id_cliente, estado)
VALUES
    (1, 'entregado'),
    (2, 'entregado'),
    (3, 'enviado'),
    (4, 'pagado'),
    (5, 'pendiente'),
    (6, 'entregado'),
    (7, 'cancelado'),
    (8, 'enviado'),
    (9, 'entregado'),
    (10, 'pagado'),
    (11, 'pendiente'),
    (12, 'entregado'),
    (13, 'enviado'),
    (14, 'cancelado'),
    (15, 'pendiente');

INSERT INTO detalle_pedido
    (id_pedido, id_producto, cantidad, precio_unitario)
VALUES

    -- Pedido 1
    (1, 1, 1, 1899.90),
    (1, 3, 2, 49.90),

    -- Pedido 2
    (2, 5, 1, 699.90),
    (2, 4, 1, 129.90),

    -- Pedido 3
    (3, 2, 1, 2499.90),
    (3, 7, 1, 199.90),

    -- Pedido 4
    (4, 6, 2, 999.90),

    -- Pedido 5
    (5, 11, 3, 39.90),
    (5, 12, 1, 119.90),

    -- Pedido 6
    (6, 8, 1, 299.90),
    (6, 7, 1, 199.90),
    (6, 3, 1, 49.90),

    -- Pedido 7
    (7, 9, 1, 359.90),

    -- Pedido 8
    (8, 10, 2, 189.90),
    (8, 13, 1, 149.90),

    -- Pedido 9
    (9, 14, 1, 699.90),
    (9, 11, 2, 39.90),

    -- Pedido 10
    (10, 15, 1, 999.90),
    (10, 3, 1, 49.90),

    -- Pedido 11
    (11, 1, 1, 1899.90),
    (11, 4, 1, 129.90),

    -- Pedido 12
    (12, 5, 1, 699.90),
    (12, 8, 1, 299.90),

    -- Pedido 13
    (13, 9, 2, 359.90),
    (13, 10, 1, 189.90),

    -- Pedido 14
    (14, 6, 1, 999.90),

    -- Pedido 15
    (15, 7, 2, 199.90),
    (15, 12, 1, 119.90);
