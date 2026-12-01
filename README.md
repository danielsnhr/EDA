# Exploratory Data Analysis (EDA) with SQL
![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge)

**Summary:** I took the sales data warehouse built in my [SQL Data Warehouse project](https://github.com/danielsnhr/data_warehouse) and explored it with SQL, step by step, to answer basic business questions: what we sell, who buys, how much we earn and what performs best.

**Tools:** SQL Server, T-SQL | **Data:** Gold layer star schema (customers, products, sales) | **Skills:** data profiling, aggregation, joins, window functions

## Repository structure

```
├── README.md
├── 01_datasets/
│   ├── gold.dim_customers
│   ├── gold.dim_products
│   └── gold.fact_sales
└── 02_scripts/
    ├── 01_database_exploration.sql
    ├── 02_dimensions_exploration.sql
    ├── 03_date_exploration.sql
    ├── 04_measures_exploration.sql
    ├── 05_magnitude_analysis.sql
    └── 06_ranking_analysis.sql
```

## Quick navigation

| Section | What you'll find |
|---|---|
| [Business questions answered](#business-questions-answered) | The questions this analysis answers |
| [The data](#the-data) | The three tables used |
| [Method: dimensions and measures](#method-dimensions-and-measures) | How every column is classified |
| [Analysis steps](#analysis-steps) | The six analysis steps and the SQL used |
| [Key findings](#key-findings) | Results and business insights |
| [Next step](#next-step) | What comes after this project |

---

## Business questions answered

- What does the database contain, and how big is it?
- Which countries, categories and products does the business cover?
- What time period do the sales span?
- What are the key business numbers (revenue, orders, customers)?
- Which categories, countries and customers bring in the most revenue?
- Which products and customers are the best and worst performers?

[↑ Back to menu](#quick-navigation)

## The data

Three tables from the warehouse Gold layer (see the [data model](#)):

| Table | Type | Contains |
|---|---|---|
| `gold.dim_customers` | Dimension | Customer name, country, gender, marital status, birth date |
| `gold.dim_products` | Dimension | Product name, category, subcategory, cost, product line |
| `gold.fact_sales` | Fact | Orders: dates, sales amount, quantity, price |

[↑ Back to menu](#quick-navigation)

## Method: dimensions and measures

Every column is classified with two questions, which makes it clear how to analyze it:

| Type | Examples | Is it numeric? | Does it make sense to add it up? | 
|---|---|---|---|
| **Dimension** (used to group) | country, category, product name, order date | No | n/a |
| **Dimension** |  customer ID, product key | Yes | No |
| **Measure** (used to calculate) | sales amount, quantity, price, cost | Yes | Yes |

Almost every business question is **a measure split by a dimension**, such as *total revenue by category* or *customers by country*.

[↑ Back to menu](#quick-navigation)

## Analysis steps 
(you can click [here](https://github.com/danielsnhr/EDA/tree/master/02_scripts) to go to the scripts folder)

| # | Step | Goal | SQL used |
|---|---|---|---|
| 1 | [Database exploration](https://github.com/danielsnhr/EDA/blob/master/02_scripts/01_Database_exploration.sql) | See what tables and columns exist | `INFORMATION_SCHEMA.TABLES`, `.COLUMNS` |
| 2 | [Dimension exploration](https://github.com/danielsnhr/EDA/blob/master/02_scripts/02_Dimensions_exploration.sql) | Find unique categories, countries, products | `SELECT DISTINCT` |
| 3 | [Date exploration](https://github.com/danielsnhr/EDA/blob/master/02_scripts/03_Date_exploration.sql) | Find the time span of the data | `MIN`, `MAX`, `DATEDIFF` |
| 4 | [Measure exploration](https://github.com/danielsnhr/EDA/blob/master/02_scripts/04_Measures_exploration.sql) | Get the key business numbers | `SUM`, `AVG`, `COUNT`, `UNION ALL` |
| 5 | [Magnitude analysis](https://github.com/danielsnhr/EDA/blob/master/02_scripts/05_Magnitud_analysis.sql) | Compare measures across dimensions | `GROUP BY`, `LEFT JOIN`, `ORDER BY` |
| 6 | [Ranking analysis](https://github.com/danielsnhr/EDA/blob/master/02_scripts/06_Ranking_analysis.sql) | Find top and bottom performers | `TOP`, `ROW_NUMBER() OVER` |

[↑ Back to menu](#quick-navigation)

## Key findings

- **Scale:** about 295 products in 4 categories, sold to customers in 6 countries
- **Period:** orders from December 2010 to January 2014 (about 4 years)
- **Revenue:** about 29M in total from about 60,000 items sold, at an average price of about 486
- **Orders:** the table has about 60,000 order lines but only about 27,000 distinct orders, because one order can contain several items
- **Customers:** about 18,000 customers, and every one of them has placed at least one order
- **Revenue driver:** the Bikes category brings in the vast majority of revenue (about 28M), while Accessories and Clothing are each under 1M
- **Top products:** the top 5 best-selling products are all bikes
- **Customer mix:** gender is split almost evenly; the United States has the most customers

[↑ Back to menu](#quick-navigation)

## Next step

Advanced analytics on the same dataset: trends over time, performance comparisons, customer segmentation and stakeholder reports.

[↑ Back to menu](#quick-navigation)
