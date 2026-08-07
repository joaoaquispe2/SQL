SELECT * FROM ventas;

-- Total ventas por ciudad

SELECT ciudad, sum(cantidad*precio_unitario) AS venta_total FROM ventas
GROUP BY ciudad;

-- Total productos vendidos por categoría

SELECT categoria, sum(cantidad) AS total_productos FROM ventas
GROUP BY categoria
ORDER BY total_productos;

-- Número de compras por cliente

SELECT cliente, count(*) FROM ventas
GROUP BY cliente;

-- Total vendido por vendedor

SELECT vendedor, sum(cantidad*precio_unitario) AS venta_total FROM ventas
GROUP BY vendedor
ORDER BY venta_total;

-- Ventas realziadas cada mes

SELECT extract(month from fecha_venta) AS mes, sum(cantidad*precio_unitario) AS venta_total 
FROM ventas
GROUP BY mes
ORDER BY mes;

-- Categorías con más de 8 ventas

SELECT categoria, count(*) AS total_ventas FROM ventas
GROUP BY categoria
HAVING count(*) > 8
ORDER BY total_ventas;

-- Clientes con compras superiores a 10000

SELECT cliente, sum(cantidad*precio_unitario) AS compra_total FROM ventas
GROUP BY cliente
HAVING sum(cantidad*precio_unitario) > 10000
ORDER BY compra_total;

-- Ciudades con promedio de ventas mayor a 1400

SELECT ciudad, avg(cantidad*precio_unitario) AS promedio_ventas FROM ventas
GROUP BY ciudad
HAVING avg(cantidad*precio_unitario) > 1400
ORDER BY promedio_ventas;

-- Clientes cuyo nombre empieza por 'A'

SELECT cliente FROM ventas
WHERE cliente LIKE 'A%'
GROUP BY cliente;

-- Ciudades que no tengan la letra 'p' de cualquier forma

SELECT ciudad FROM ventas
WHERE ciudad NOT ILIKE '%p%'
GROUP BY ciudad;

-- Productos con nombre de exactamente 10 caracteres

SELECT producto FROM ventas
WHERE producto LIKE '__________'
GROUP BY producto;