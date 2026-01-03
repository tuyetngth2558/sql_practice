-- ============================================
-- LEVEL 2 — INTERMEDIATE (4 câu)
-- Kiểm tra: GROUP BY – Aggregation – HAVING
-- ============================================

-- ============================================
-- Câu 5 — Tính tổng doanh thu theo trạng thái đơn hàng
-- ============================================
-- Mục tiêu: Test khả năng tổng hợp dữ liệu theo nhóm
-- Kỹ năng: GROUP BY, SUM

SELECT 
    status,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value
FROM orders
GROUP BY status
ORDER BY total_revenue DESC;


-- ============================================
-- Câu 6 — Tìm khách hàng có tổng giá trị đơn hàng > 50 triệu
-- ============================================
-- Mục tiêu: Test khả năng lọc sau khi nhóm
-- Kỹ năng: GROUP BY, HAVING, SUM

SELECT 
    c.customer_id,
    c.city,
    c.gender,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.city, c.gender
HAVING SUM(o.total_amount) > 50000000
ORDER BY total_spent DESC;


-- ============================================
-- Câu 7 — Tính doanh thu theo tháng năm 2024
-- ============================================
-- Mục tiêu: Test khả năng xử lý date và nhóm theo thời gian
-- Kỹ năng: DATE functions, GROUP BY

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
-- Câu 8 — Top 5 sản phẩm bán chạy nhất
-- ============================================
-- Mục tiêu: Test khả năng JOIN nhiều bảng và tổng hợp
-- Kỹ năng: Multiple JOINs, GROUP BY, ORDER BY, LIMIT

SELECT 
    p.product_id,
    p.category,
    p.brand,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.price * oi.quantity) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'delivered'
GROUP BY p.product_id, p.category, p.brand
ORDER BY total_quantity_sold DESC
LIMIT 5;
