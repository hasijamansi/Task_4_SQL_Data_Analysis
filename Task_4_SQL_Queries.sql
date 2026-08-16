-- =========================================================
-- TASK 4: SQL FOR DATA ANALYSIS
-- Name: Mansi Hasija
-- Date: 14 August 2026
-- =========================================================

USE task4_sql_analysis;


-- =========================================================
-- Q1. Display the first 10 records from the sales table.
-- =========================================================

SELECT *
FROM sales
LIMIT 10;


-- =========================================================
-- Q2. Retrieve the first 10 sales records where the
--     Category is Electronics.
-- =========================================================

SELECT *
FROM sales
WHERE Category = 'Electronics'
LIMIT 10;


-- =========================================================
-- Q3. Display the sales records in descending order
--     of Amount.
-- =========================================================

SELECT *
FROM sales
ORDER BY Amount DESC
LIMIT 10;


-- =========================================================
-- Q4. Calculate total sales amount for each category.
-- =========================================================

SELECT
    Category,
    SUM(Amount) AS Total_Sales
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;


-- =========================================================
-- Q5. Calculate the total sales amount and average
--     profit across all sales records.
-- =========================================================

SELECT
    SUM(Amount) AS Total_Sales,
    AVG(Profit) AS Average_Profit
FROM sales;


-- =========================================================
-- CREATE CUSTOMER TABLE FOR JOIN OPERATIONS
-- =========================================================

CREATE TABLE customers AS
SELECT DISTINCT
    CustomerName,
    State,
    City
FROM sales;


-- =========================================================
-- Q6. Display sales information along with the
--     corresponding customer details using an INNER JOIN.
-- =========================================================

SELECT
    s.`Order ID`,
    s.Amount,
    s.Profit,
    s.CustomerName,
    c.State,
    c.City
FROM sales s
INNER JOIN customers c
    ON s.CustomerName = c.CustomerName
LIMIT 10;


-- =========================================================
-- Q7. Display all sales records along with matching
--     customer details using a LEFT JOIN.
-- =========================================================

SELECT
    s.`Order ID`,
    s.Amount,
    s.Profit,
    s.CustomerName,
    c.State,
    c.City
FROM sales s
LEFT JOIN customers c
    ON s.CustomerName = c.CustomerName
LIMIT 10;


-- =========================================================
-- Q8. Display customer details along with matching
--     sales information using a RIGHT JOIN.
-- =========================================================

SELECT
    s.`Order ID`,
    s.Amount,
    s.Profit,
    s.CustomerName,
    c.State,
    c.City
FROM sales s
RIGHT JOIN customers c
    ON s.CustomerName = c.CustomerName
LIMIT 10;


-- =========================================================
-- Q9. Find sales records where Amount is greater than
--     the average sales amount.
-- =========================================================

SELECT
    `Order ID`,
    Amount,
    Profit,
    Category,
    CustomerName
FROM sales
WHERE Amount > (
    SELECT AVG(Amount)
    FROM sales
)
LIMIT 10;


-- =========================================================
-- Q10. Create a view showing total sales and total
--      profit by State.
-- =========================================================

CREATE VIEW state_sales_summary AS
SELECT
    State,
    SUM(Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY State
ORDER BY Total_Sales DESC;


-- Verify the view
SELECT *
FROM state_sales_summary;


-- =========================================================
-- Q11. Create an index on CustomerName for query
--      optimization.
-- =========================================================

CREATE INDEX idx_customer
ON sales(CustomerName(50));


-- Verify the index
SHOW INDEX FROM sales;


-- Check the query execution plan
EXPLAIN
SELECT *
FROM sales
WHERE CustomerName = 'David Padilla';

-- =========================================================
-- END OF TASK 4
-- =========================================================