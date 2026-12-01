/*
++++++++++++++++++++++++++++++++++++++++++++++++++
03) Date Exploration: Find the bounderies of dates
++++++++++++++++++++++++++++++++++++++++++++++++++
Purpose:
    - To explore the structure of dimension tables.

SQL Functions Used:
    - DISTINCT
    - ORDER BY
*/

-- Find the order dates (first & last order)
SELECT 
	MIN(order_date) AS firs_order_date,
	MAX(order_date) AS last_order_date
FROM gold.fact_sales

-- How many years of sales are available
SELECT 
	DATEDIFF(year, MIN(order_date), MAX(order_date)) AS order_range_years
FROM gold.fact_sales;

-- Find the youngest and oldest customer 
SELECT 
	MIN(birthdate) AS oldest_customer,
	MAX(birthdate) AS youngest_customer,
	DATEDIFF(YEAR, MIN(birthdate), GETDATE()) AS age_oldest_cust,
	DATEDIFF(YEAR, MAX(birthdate), GETDATE()) AS age_youngest_cust
FROM gold.dim_customers;
	