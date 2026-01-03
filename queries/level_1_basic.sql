-- ============================================
-- LEVEL 1 — BASIC (4 câu)
-- Kiểm tra: SELECT – WHERE – JOIN
-- ============================================

-- ============================================
-- Câu 1 — Lấy danh sách khách hàng ở Hà Nội
-- ============================================
-- Mục tiêu: Test khả năng sử dụng WHERE clause cơ bản
-- Kỹ năng: Filtering data

SELECT *
FROM customers
WHERE city = 'Hà Nội';


-- ============================================
-- Câu 2 — Lấy 10 đơn hàng mới nhất
-- ============================================
-- Mục tiêu: Test khả năng sắp xếp và giới hạn kết quả
-- Kỹ năng: ORDER BY, LIMIT

SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 10;


-- ============================================
-- Câu 3 — Đếm số lượng khách hàng theo thành phố
-- ============================================
-- Mục tiêu: Test khả năng nhóm dữ liệu và đếm
-- Kỹ năng: GROUP BY, COUNT

SELECT 
    city, 
    COUNT(*) AS total_customers
FROM customers
GROUP BY city;


-- ============================================
-- Câu 4 — JOIN 2 bảng để lấy chi tiết đơn hàng
-- ============================================
-- Mục tiêu: Test khả năng JOIN cơ bản giữa 2 bảng
-- Kỹ năng: INNER JOIN

SELECT 
    o.order_id, 
    c.customer_id, 
    c.city, 
    o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;
