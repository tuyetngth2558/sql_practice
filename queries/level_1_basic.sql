-- ============================================
-- LEVEL 1 — BASIC SQL
-- Objective: Test basic filtering, sorting, aggregation, and JOIN
-- ============================================

-- ============================================
-- Q1. Retrieve all customers living in Hanoi
-- ============================================
-- Focus: WHERE clause
-- Skills: Basic filtering

SELECT *
FROM customers
WHERE city = 'Hanoi';


-- ============================================
-- Q2. Get the 10 most recent orders
-- ============================================
-- Focus: ORDER BY, LIMIT
-- Skills: Sorting and limiting results

SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 10;


-- ============================================
-- Q3. Count the number of customers by city
-- ============================================
-- Focus: GROUP BY
-- Skills: Aggregation and grouping

SELECT 
    city, 
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;


-- ============================================
-- Q4. Join customers and orders to show basic order details
-- ============================================
-- Expected fields: order_id, customer_id, city, total_amount
-- Focus: INNER JOIN
-- Skills: Joining two tables

SELECT 
    o.order_id, 
    c.customer_id, 
    c.city, 
    o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;
