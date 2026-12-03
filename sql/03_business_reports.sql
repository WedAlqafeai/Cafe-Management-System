
USE CafeManagement;



-- 1. Total Revenue



SELECT
    ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM Order_Details;





-- 2. Best-Selling Products



SELECT
    p.product_name,
    SUM(od.quantity) AS units_sold,
    ROUND(SUM(od.quantity * od.unit_price), 2) AS revenue
FROM Order_Details od
JOIN Products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 10;





-- 3. Highest-Spending Customers



SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.quantity * od.unit_price), 2) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 10;




-- 4. Revenue by Category


SELECT
    cat.category_name,
    ROUND(SUM(od.quantity * od.unit_price), 2)
        AS category_revenue
FROM Categories cat
JOIN Products p ON cat.category_id = p.category_id
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY cat.category_id, cat.category_name
ORDER BY category_revenue DESC;





-- 5. Employee Performance


SELECT
    e.employee_name,
    e.job_title,
    COUNT(DISTINCT o.order_id) AS orders_handled
FROM Employees e
LEFT JOIN Orders o ON e.employee_id = o.employee_id
GROUP BY e.employee_id, e.employee_name, e.job_title
ORDER BY orders_handled DESC;




-- 6. Monthly Revenue


SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(od.quantity * od.unit_price), 2)
        AS monthly_revenue
FROM Orders o
JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;
