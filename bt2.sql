-- 1. Tạo View
CREATE VIEW v_order_summary AS
SELECT
    c.full_name,
    o.total_amount,
    o.order_date
FROM
    customer c
JOIN
    orders o ON c.customer_id = o.customer_id;

-- 2. Truy vấn để xem tất cả dữ liệu từ View
SELECT * FROM v_order_summary;

-- 3. Cập nhật tổng tiền đơn hàng thông qua View
UPDATE orders
SET total_amount = 550.00
WHERE order_id = 101;

-- 4. Tạo View thứ hai v_monthly_sales
CREATE VIEW v_monthly_sales AS
SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM
    orders
GROUP BY
    sales_year,
    sales_month
ORDER BY
    sales_year,
    sales_month;

-- 5. Thử DROP View và ghi chú sự khác biệt
DROP VIEW v_order_summary;
DROP VIEW v_monthly_sales;

/*
Lệnh DROP VIEW chỉ xóa một định nghĩa truy vấn, trong khi DROP MATERIALIZED VIEW xóa một bảng dữ liệu thực tế được lưu trữ trên đĩa
*/