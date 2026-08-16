# Task 4 – SQL for Data Analysis

**Name:** Mansi Hasija  
**Date:** 14 August 2026

## Objective

The objective of this task is to perform data analysis using SQL and demonstrate fundamental and advanced SQL concepts on a sales dataset.

## Tools Used

- MySQL Workbench
- GitHub

## Dataset

The analysis was performed using the **Sales Dataset**, containing sales transaction and customer-related information.

Key fields include:

- Order ID
- Amount
- Profit
- Quantity
- Category
- Sub-Category
- Payment Mode
- Order Date
- Customer Name
- State
- City
- Year-Month

## SQL Concepts Covered

The following SQL concepts were implemented:

1. SELECT and LIMIT
2. WHERE filtering
3. ORDER BY
4. GROUP BY and aggregate functions
5. SUM and AVG
6. INNER JOIN
7. LEFT JOIN
8. RIGHT JOIN
9. Subqueries
10. CREATE VIEW
11. Indexing and query optimization using EXPLAIN

## Key Analysis

### Sales by Category

The analysis calculated total sales for each category using `SUM()` and `GROUP BY`.

### Overall Sales and Profit

The total sales amount and average profit were calculated using aggregate functions.

### Customer Analysis

Customer information was combined with sales information using INNER JOIN, LEFT JOIN, and RIGHT JOIN.

### Subquery Analysis

Sales records with an amount greater than the average sales amount were identified using a subquery.

### State Sales View

A view named `state_sales_summary` was created to summarize total sales and total profit by state.

### Query Optimization

An index named `idx_customer` was created on `CustomerName`. The `EXPLAIN` command confirmed that MySQL used the `idx_customer` index for customer-based filtering.

## Files Included

- `Task_4_SQL_Queries.sql` – Complete SQL queries
- `Sales Dataset.csv` – Dataset used for analysis
- SQL output screenshots – Evidence of query execution and results

## Conclusion

This task demonstrates the use of SQL for data retrieval, filtering, aggregation, joins, subqueries, views, and query optimization. The analysis provides a structured approach to extracting useful insights from sales data.
