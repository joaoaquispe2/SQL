-- Ventas del día 2022-11-05

SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05'
ORDER BY sale_time;

-- Ventas de categoría Clothing de cantidad mayor a 4 del mes de Noviembre-2022

SELECT * FROM retail_sales
WHERE category = 'Clothing' AND quantity > 3
	AND sale_date > '2022-10-31' AND sale_date < '2022-12-01'
ORDER BY sale_date;

-- Ventas totales por categoría

SELECT category, sum(total_sale) AS total_sales, count(*) AS total_orders
FROM retail_sales
GROUP BY category;

-- Edad promedio de clientes que compran en categoría Beauty

SELECT round(avg(age),2) AS average_age FROM retail_sales
WHERE category = 'Beauty';

-- Ventas con total de venta mayor a 1000

SELECT * FROM retail_sales
WHERE total_sale > 1000;

-- Cantidad de ventas realizadas por género en cada categoría

SELECT category, gender, count(*) AS total_orders FROM retail_sales
GROUP BY category, gender
ORDER BY total_orders;

-- Ventas promedio por cada mes. Mejor mes de venta por cada año

WITH average_sales AS (
	SELECT extract(year from sale_date) AS year_sale, 
	extract(month from sale_date) AS month_sale,
	avg(total_sale) AS average_sales,
	rank() over(PARTITION BY extract(year from sale_date) 
		ORDER BY avg(total_sale) DESC) AS ranking
	FROM retail_sales
	GROUP BY year_sale, month_sale
)

SELECT year_sale, month_sale, average_sales
FROM average_sales
WHERE ranking = 1;

-- Top 5 clientes por monto total de ventas

SELECT customer_id, sum(total_sale) AS total_sales FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

-- Cantidad de clientes únicos que han comprado items de cada categoria

SELECT customer_id FROM retail_sales
GROUP BY customer_id
HAVING count(DISTINCT category) = 3
ORDER BY customer_id;

-- Crear columna Shift de acuerdo a la hora de venta

WITH hourly_sale AS(
	SELECT *, CASE
		WHEN extract(hour from sale_time) < 12 THEN 'Morning'
		WHEN extract(hour from sale_time) BETWEEN 12 AND 17  THEN 'Afternoon'
		ELSE 'Evening'
		END AS shift
	FROM retail_sales
)

SELECT shift, count(*) AS total_orders FROM hourly_sale
GROUP BY shift;