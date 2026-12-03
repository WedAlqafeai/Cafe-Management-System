
USE CafeManagement;

-- View 1: Customer Order Summary


CREATE OR REPLACE VIEW Customer_Order_Summary AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(
        SUM(od.quantity * od.unit_price), 0
    ) AS total_spent
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
LEFT JOIN Order_Details od
    ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name;




-- View 2: Cafe Menu


CREATE OR REPLACE VIEW Cafe_Menu AS
SELECT
    p.product_id,
    p.product_name,
    p.price,
    c.category_name
FROM Products p
JOIN Categories c
    ON p.category_id = c.category_id;
