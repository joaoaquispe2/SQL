-- Crear BD

CREATE DATABASE retail_project;

-- Crear tabla

CREATE TABLE retail_sales (
	transactions_id int PRIMARY KEY,
	sale_date DATE,
	sale_time TIME,
	customer_id INT,
	gender VARCHAR(15),
	age INT,
	category VARCHAR(15),
	quantiy INT,
	price_per_unit FLOAT,
	cogs FLOAT,
	total_sale FLOAT
);

SELECT * FROM retail_sales;

-- Data Insertada por CSV