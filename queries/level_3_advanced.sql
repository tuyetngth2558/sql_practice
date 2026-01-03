-- ============================================
-- LEVEL 3 — ADVANCED SQL
-- Objective: Test Window Functions
-- ============================================

-- ============================================
-- Q9. Rank customers by total spending
-- ============================================
-- Focus: RANK() and ROW_NUMBER() window functions
-- Skills: Ranking with window functions

SELECT 
    c.customer_id,
    c.city,
    c.gender,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS spending_rank,
    ROW_NUMBER() OVER (ORDER BY SUM(o.total_amount) DESC) AS row_num
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.city, c.gender
ORDER BY spending_rank
LIMIT 20;


-- ============================================
-- Q10. Calculate revenue percentage by city
-- ============================================
-- Focus: SUM() OVER() for percentage calculations
-- Skills: Window aggregation, percentage calculation

SELECT 
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.total_amount) AS city_revenue,
    SUM(SUM(o.total_amount)) OVER () AS total_revenue,
    ROUND(SUM(o.total_amount) * 100.0 / SUM(SUM(o.total_amount)) OVER (), 2) AS revenue_percentage
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.city
ORDER BY city_revenue DESC;


-- ============================================
-- Q11. Compare current month vs previous month revenue
-- ============================================
-- Focus: LAG() window function
-- Skills: Period-over-period comparison

SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(total_amount) AS monthly_revenue,
    LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS prev_month_revenue,
    SUM(total_amount) - LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS revenue_diff,
    ROUND(
        (SUM(total_amount) - LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date))) 
        * 100.0 / NULLIF(LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)), 0), 
        2
    ) AS growth_percentage
FROM orders
WHERE status = 'delivered'
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;


-- ============================================
-- Q12. Find top 3 products per category
-- ============================================
-- Focus: PARTITION BY with ROW_NUMBER()
-- Skills: Ranking within groups

WITH product_sales AS (
    SELECT 
        p.product_id,
        p.category,
        p.brand,
        SUM(oi.quantity) AS total_quantity_sold,
        SUM(oi.price * oi.quantity) AS total_revenue,
        ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(oi.quantity) DESC) AS rank_in_category
    FROM products p
    INNER JOIN order_items oi ON p.product_id = oi.product_id
    INNER JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status = 'delivered'
    GROUP BY p.product_id, p.category, p.brand
)
SELECT 
    category,
    product_id,
    brand,
    total_quantity_sold,
    total_revenue,
    rank_in_category
FROM product_sales
WHERE rank_in_category <= 3
ORDER BY category, rank_in_category;
