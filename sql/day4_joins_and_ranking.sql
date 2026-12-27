/* ============================================================================
   Project 1: Automated Sales & Executive KPI Dashboard
   File: day4_joins_and_ranking.sql
   Environment: SQL Server Management Studio (SSMS 2022)
   Database: Day4_Practice
   Tables: dbo.orders, dbo.customers, dbo.returns
   Purpose: Practice INNER JOIN, LEFT JOIN + COALESCE, and ROW_NUMBER() ranking.
   ============================================================================ */

USE Day4_Practice;
GO

-- 1. INNER JOIN: Combine orders with customer details (matched rows only)
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    c.segment,
    o.sales,
    o.profit
FROM dbo.orders AS o
INNER JOIN dbo.customers AS c
    ON o.customer_id = c.customer_id;

-- 2. LEFT JOIN + COALESCE: Keep all orders and replace NULL return flags with 'No'
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    c.segment,
    o.sales,
    o.profit,
    COALESCE(r.returned, 'No') AS returned_flag
FROM dbo.orders AS o
INNER JOIN dbo.customers AS c
    ON o.customer_id = c.customer_id
LEFT JOIN dbo.returns AS r
    ON o.order_id = r.order_id;

-- 3. ROW_NUMBER(): Rank orders per customer from highest to lowest sales
SELECT
    customer_id,
    order_id,
    sales,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY sales DESC
    ) AS sales_rank
FROM dbo.orders;

-- 4. Subquery filter: Keep only each customer's #1 largest order
SELECT
    customer_id,
    order_id,
    sales
FROM (
    SELECT
        customer_id,
        order_id,
        sales,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY sales DESC
        ) AS rn
    FROM dbo.orders
) AS ranked_orders
WHERE rn = 1;
