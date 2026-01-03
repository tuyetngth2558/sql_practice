-- ============================================
-- LEVEL 3 — ADVANCED (4 câu)
-- Kiểm tra: Window Functions
-- ============================================

-- ============================================
-- Câu 9 — Xếp hạng khách hàng theo tổng chi tiêu
-- ============================================
-- Mục tiêu: Test khả năng sử dụng RANK/ROW_NUMBER
-- Kỹ năng: Window functions, RANK()

SELECT 
    c.customer_id,
    c.city,
    c.gender,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS spending_rank,
    ROW_NUMBER() OVER (ORDER BY SUM(o.total_amount) DESC) AS row_num
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.city, c.gender
ORDER BY spending_rank;


-- ============================================
-- Câu 10 — Tính tỷ lệ % doanh thu của mỗi thành phố
-- ============================================
-- Mục tiêu: Test khả năng tính tỷ lệ phần trăm với window function
-- Kỹ năng: Window functions, SUM() OVER()

SELECT 
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.total_amount) AS city_revenue,
    SUM(SUM(o.total_amount)) OVER () AS total_revenue,
    ROUND(SUM(o.total_amount) * 100.0 / SUM(SUM(o.total_amount)) OVER (), 2) AS revenue_percentage
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.city
ORDER BY city_revenue DESC;


-- ============================================
-- Câu 11 — So sánh doanh thu tháng hiện tại vs tháng trước
-- ============================================
-- Mục tiêu: Test khả năng sử dụng LAG/LEAD
-- Kỹ năng: Window functions, LAG()

SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(total_amount) AS monthly_revenue,
    LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS prev_month_revenue,
    SUM(total_amount) - LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)) AS revenue_diff,
    ROUND(
        (SUM(total_amount) - LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date))) 
        * 100.0 / LAG(SUM(total_amount)) OVER (ORDER BY YEAR(order_date), MONTH(order_date)), 
        2
    ) AS growth_percentage
FROM orders
WHERE status = 'delivered'
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;


-- ============================================
-- Câu 12 — Tìm top 3 sản phẩm bán chạy nhất mỗi danh mục
-- ============================================
-- Mục tiêu: Test khả năng partition và rank theo nhóm
-- Kỹ năng: Window functions, PARTITION BY, ROW_NUMBER()

WITH product_sales AS (
    SELECT 
        p.product_id,
        p.category,
        p.brand,
        SUM(oi.quantity) AS total_quantity_sold,
        SUM(oi.price * oi.quantity) AS total_revenue,
        ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(oi.quantity) DESC) AS rank_in_category
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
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
