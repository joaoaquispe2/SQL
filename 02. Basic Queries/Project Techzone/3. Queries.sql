-- Todas las filas de la tabla Clientes

SELECT * FROM clientes;

-- Mostrar nombre y ciudad de Clientes

SELECT nombre, ciudad FROM clientes;

-- Mostrar precios de Productos con un Alias

SELECT producto, categoria, precio as precio_soles FROM productos;

-- Mostrar todas las ciudades sin repetirse

SELECT DISTINCT ciudad FROM clientes;

-- Mostrar únicamente 10 primeros clientes

SELECT * FROM clientes
LIMIT 10;

-- Clientes que viven en lima

SELECT * FROM clientes
WHERE ciudad = 'Lima';

-- Clientes mayores a 30 años

SELECT * FROM clientes
WHERE edad > 30;

-- Productos de precio mayor a 1000

SELECT * FROM productos
WHERE precio > 1000;

-- Ventas con cantidad mayor a 2

SELECT * FROM ventas
WHERE cantidad > 2;

-- Productos que no son de categoría Accesorios

SELECT * FROM productos
WHERE NOT categoria = 'Accesorios';

-- Clientes de Cusco o Arequipa

SELECT * FROM clientes
WHERE ciudad = 'Cusco' or ciudad = 'Arequipa'
ORDER BY ciudad;

-- Productos ordenados alfabéticamente

SELECT * FROM productos
ORDER BY producto;

-- Ventas ordenadas por cantidad

SELECT * FROM ventas
ORDER BY cantidad DESC;