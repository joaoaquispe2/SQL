-- Total de registros

SELECT count(*) FROM retail_sales;

-- Total de clientes

SELECT count(*) FROM (SELECT DISTINCT customer_id FROM retail_sales);

-- Categorías diferentes

SELECT DISTINCT category FROM retail_sales;

-- Ver nulos

SELECT * FROM retail_sales
WHERE transactions_id IS NULL OR sale_date IS NULL OR sale_time IS NULL
	OR gender IS NULL OR age IS NULL OR category IS NULL OR quantity IS NULL
	OR cogs IS NULL OR price_per_unit IS NULL OR total_sale IS NULL
	OR customer_id IS NULL;

--Eliminar nulos

DELETE FROM retail_sales
WHERE transactions_id IS NULL OR sale_date IS NULL OR sale_time IS NULL
	OR gender IS NULL OR age IS NULL OR category IS NULL OR quantity IS NULL
	OR cogs IS NULL OR price_per_unit IS NULL OR total_sale IS NULL
	OR customer_id IS NULL;