-- ============================================
-- LEVEL 4 — EXPERT SQL
-- Objective: Test CTE, Subquery, CASE
-- ============================================

-- ============================================
-- Q13. Customer segmentation by spending tier
-- ============================================
-- Focus: CASE WHEN for categorization
-- Skills: CTE, CASE statement, customer segmentation

WITH customer_spending AS (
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
)
SELECT 
    customer_id,
    city,
    gender,
    total_orders,
    total_spent,
    CASE 
        WHEN total_spent >= 100000000 THEN 'VIP'
        WHEN total_spent >= 50000000 THEN 'Gold'
        WHEN total_spent >= 20000000 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM customer_spending
ORDER BY total_spent DESC;


-- ============================================
-- Q14. Find customers with above-average order value
-- ============================================
-- Focus: Subquery in HAVING clause
-- Skills: Subquery, comparing against aggregated values

SELECT 
    c.customer_id,
    c.city,
    c.gender,
    COUNT(o.order_id) AS total_orders,
    AVG(o.total_amount) AS avg_order_value,
    (SELECT AVG(total_amount) FROM orders WHERE status = 'delivered') AS overall_avg
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.city, c.gender
HAVING AVG(o.total_amount) > (
    SELECT AVG(total_amount) 
    FROM orders 
    WHERE status = 'delivered'
)
ORDER BY avg_order_value DESC;


-- ============================================
-- Q15. Cohort retention analysis
-- ============================================
-- Focus: Multiple CTEs for complex business logic
-- Skills: Advanced CTE, date functions, cohort analysis

WITH customer_first_order AS (
    -- Find the first order date for each customer
    SELECT 
        customer_id,
        MIN(order_date) AS first_order_date,
        DATE_FORMAT(MIN(order_date), '%Y-%m') AS cohort_month
    FROM orders
    WHERE status = 'delivered'
    GROUP BY customer_id
),
customer_orders AS (
    -- Get all orders with cohort information
    SELECT 
        o.customer_id,
        o.order_date,
        cfo.cohort_month,
        cfo.first_order_date,
        TIMESTAMPDIFF(MONTH, cfo.first_order_date, o.order_date) AS months_since_first_order
    FROM orders o
    INNER JOIN customer_first_order cfo ON o.customer_id = cfo.customer_id
    WHERE o.status = 'delivered'
),
cohort_data AS (
    -- Calculate active customers per cohort per month
    SELECT 
        cohort_month,
        months_since_first_order,
        COUNT(DISTINCT customer_id) AS active_customers
    FROM customer_orders
    GROUP BY cohort_month, months_since_first_order
),
cohort_size AS (
    -- Calculate total customers in each cohort
    SELECT 
        cohort_month,
        COUNT(DISTINCT customer_id) AS total_customers
    FROM customer_first_order
    GROUP BY cohort_month
)
SELECT 
    cd.cohort_month,
    cd.months_since_first_order,
    cd.active_customers,
    cs.total_customers,
    ROUND(cd.active_customers * 100.0 / cs.total_customers, 2) AS retention_rate
FROM cohort_data cd
INNER JOIN cohort_size cs ON cd.cohort_month = cs.cohort_month
ORDER BY cd.cohort_month, cd.months_since_first_order;
