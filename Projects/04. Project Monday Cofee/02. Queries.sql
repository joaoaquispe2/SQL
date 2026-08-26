SELECT * FROM city;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM sales;

-- Cuántas personas consumen café por ciudad (25% de la población)

SELECT city_name, round(population * 0.25/1000000, 2) AS coffee_consumers_millions 
FROM city
ORDER BY coffee_consumers_millions DESC;

-- Cuál fue el ingreso total generado en todas las ciudades el último cuarto del 2023

SELECT sum(total) AS total_revenue FROM sales
WHERE sale_date BETWEEN '2023-10-01'::DATE AND '2023-12-31'::DATE;

-- Ingreso generado por ciudad en el último cuarto del 2023

SELECT cy.city_name, sum(s.total) AS total_revenue FROM sales AS s
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN city as cy ON c.city_id = cy.city_id
WHERE s.sale_date BETWEEN '2023-10-01'::DATE AND '2023-12-31'::DATE
GROUP BY cy.city_name
ORDER BY total_revenue DESC;

-- Unidades de cada producto de café vendidas

SELECT p.product_name, count(*) AS total_sales FROM sales AS s
INNER JOIN products AS p ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- Venta promedio por cliente en cada ciudad

SELECT cy.city_name, sum(s.total) AS total_revenue,
	count(DISTINCT s.customer_id) AS total_customers, 
	round(sum(s.total)::numeric/COUNT(DISTINCT s.customer_id)::numeric, 2) 
	AS avg_sale_per_customer
FROM sales AS s
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN city as cy ON c.city_id = cy.city_id
GROUP BY cy.city_name
ORDER BY avg_sale_per_customer DESC;

-- Lista de ciudades con su población promedio bebedora de café y los clientes actuales

WITH coffe_consumers AS(
	SELECT city_id, round(population * 0.25/1000000, 2) AS coffee_consumers_millions 
	FROM city
), 
	coffe_customers AS (
	SELECT c.city_id, count(DISTINCT s.customer_id) AS total_customers FROM sales AS S
	INNER JOIN customers AS c ON s.customer_id = c.customer_id
	GROUP BY c.city_id
)

SELECT ccm.city_id, ccm.coffee_consumers_millions, ccs.total_customers
FROM coffe_consumers AS ccm
INNER JOIN coffe_customers AS ccs ON ccm.city_id = ccs.city_id;

-- Top 3 productos por ciudad

WITH product_ranking AS (
	SELECT cy.city_name, p.product_name, count(p.product_name) AS total_sales,
		dense_rank() over(PARTITION BY cy.city_name ORDER BY count(p.product_name) DESC) AS ranking
	FROM sales AS s
	INNER JOIN products AS p ON s.product_id = p.product_id
	INNER JOIN customers AS c ON s.customer_id = c.customer_id
	INNER JOIN city AS cy ON c.city_id = cy.city_id
	GROUP BY cy.city_name, p.product_name
	ORDER BY cy.city_name, total_sales DESC
)

SELECT city_name, product_name, total_sales FROM product_ranking
WHERE ranking <= 3;

-- Cantidad de clientes únicos que han comprado solo café por ciudad

SELECT cy.city_name, count(DISTINCT s.customer_id) AS total_coffee_customers
FROM sales AS s
INNER JOIN customers AS c ON s.customer_id = c.customer_id
INNER JOIN city AS cy ON cy.city_id = c.city_id
WHERE s.product_id BETWEEN 1 AND 14
GROUP BY cy.city_name
ORDER BY total_coffee_customers DESC;

-- Venta y renta promedio por cliente por ciudad

WITH city_sales_customers AS (
	SELECT cy.city_name, sum(s.total) AS total_revenue, 
	count(DISTINCT s.customer_id) AS total_customers FROM sales AS S
	INNER JOIN customers AS c ON s.customer_id = c.customer_id
	INNER JOIN city as cy ON c.city_id = cy.city_id
	GROUP BY cy.city_name
)

SELECT cy.city_name, cs.total_revenue, cy.estimated_rent, cs.total_customers,
	round(cs.total_revenue::numeric/cs.total_customers::numeric, 2) 
	AS avg_sale_per_customer,
	round(cy.estimated_rent::numeric/cs.total_customers::numeric, 2) 
	AS avg_rent_per_customer
FROM city AS cy
INNER JOIN city_sales_customers AS cs ON cs.city_name = cy.city_name;

-- Ratio de crecimiento de ventas (o decrecimiento) mensualmente por ciudad

WITH monthly_sales AS (
	SELECT cy.city_name, extract(year from s.sale_date) AS year_date, 
	extract(month from s.sale_date) AS month_date, sum(s.total) AS month_sale
	FROM sales AS s
	INNER JOIN customers AS c ON s.customer_id = c.customer_id
	INNER JOIN city AS cy ON cy.city_id = c.city_id
	GROUP BY 1, 2, 3
	ORDER BY 1, 2, 3
), 
	growth_ratio AS (
	SELECT city_name, year_date, month_date, 
		lag(month_sale) over(PARTITION BY city_name ORDER BY year_date, month_date) 
		AS last_month_sale, month_sale
	FROM monthly_sales
	)

SELECT *, 
	round((month_sale::numeric - last_month_sale::numeric)/last_month_sale::numeric, 3)
AS growth_ratio 
FROM growth_ratio
WHERE last_month_sale IS NOT NULL;