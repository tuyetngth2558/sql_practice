-- ============================================
-- LEVEL 2 — INTERMEDIATE SQL
-- Objective: Test GROUP BY, Aggregation, HAVING
-- ============================================

-- ============================================
-- Q5. Calculate total revenue by order status
-- ============================================
-- Focus: GROUP BY with multiple aggregations
-- Skills: SUM, COUNT, AVG with grouping

SELECT 
    status,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value,
    MIN(total_amount) AS min_order_value,
    MAX(total_amount) AS max_order_value
FROM orders
GROUP BY status
ORDER BY total_revenue DESC;


-- ============================================
-- Q6. Find customers with total order value > 50M VND
-- ============================================
-- Focus: HAVING clause
-- Skills: Filtering aggregated results

SELECT 
    c.customer_id,
    c.city,
    c.gender,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.city, c.gender
HAVING SUM(o.total_amount) > 50000000
ORDER BY total_spent DESC;


-- ============================================
-- Q7. Calculate monthly revenue for 2024
-- ============================================
-- Focus: Date functions with GROUP BY
-- Skills: YEAR(), MONTH(), date aggregation

SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS monthly_revenue,
    AVG(total_amount) AS avg_order_value
FROM orders
WHERE status = 'delivered' 
    AND YEAR(order_date) = 2024
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;


-- ============================================
-- Q8. Top 5 best-selling products
-- ============================================
-- Focus: Multiple JOINs with aggregation
-- Skills: Joining 3+ tables, complex aggregation

SELECT 
    p.product_id,
    p.category,
    p.brand,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.price * oi.quantity) AS total_revenue
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
INNER JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'delivered'
GROUP BY p.product_id, p.category, p.brand
ORDER BY total_quantity_sold DESC
LIMIT 5;
