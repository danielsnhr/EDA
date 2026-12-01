
/*
++++++++++++++++++++++++
04) Measures Exploration
++++++++++++++++++++++++
Purpose:
    - To calculate aggregated metrics (e.g., totals, averages) for quick insights.
    - To identify overall trends or spot anomalies.

SQL Functions Used:
    - COUNT(), SUM(), AVG()
*/

-- Find the Total Sales
SELECT 
	SUM(sales_amount) AS total_sales
FROM gold.fact_sales;

-- Find how many items are sold
SELECT 
	SUM(quantity) AS total_quantity
FROM gold.fact_sales

-- Find the avg selling price
SELECT 
	AVG(price)
FROM gold.fact_sales

-- Find the total number of orders
SELECT 
	COUNT(order_number) AS total_orders,
	COUNT(DISTINCT order_number) AS total__unique_orders
FROM gold.fact_sales;

-- Find the total number of products
SELECT COUNT(DISTINCT product_name) FROM gold.dim_products;

-- Find the total number of customers
SELECT COUNT(DISTINCT customer_key) as total_customers FROM gold.dim_customers

-- Find the total number of customers that has places an order
SELECT COUNT(DISTINCT customer_key) as total_customers FROM gold.fact_sales

SELECT 
	'Total Sales' AS 'measure_name',
	SUM(sales_amount) AS 'measure_value'
FROM gold.fact_sales
UNION ALL
SELECT 
	'Total Quantity',
	SUM(quantity)
FROM gold.fact_sales
UNION ALL
SELECT 
	'Avg selling price',
	AVG(price)
FROM gold.fact_sales
UNION ALL
SELECT 
	'Total Number of Orders',
	COUNT(DISTINCT order_number) AS total__unique_orders
FROM gold.fact_sales
UNION ALL
SELECT 
	'Total number of Products',
	COUNT(DISTINCT product_name)
FROM gold.dim_products
UNION ALL
SELECT 
	'Total Number of Customers',
	COUNT(DISTINCT customer_key)
FROM gold.dim_customers
UNION ALL
SELECT
	'Customers that placed an order',
	COUNT(DISTINCT customer_key) 
FROM gold.fact_sales;