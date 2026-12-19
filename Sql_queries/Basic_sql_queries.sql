-- Display all customers from Chennai
SELECT * FROM Customers
WHERE city = 'chennai';

-- Find products whose price is greater than ₹1,000.
SELECT * FROM Products
WHERE price > 1000;

-- Display orders placed during a particular month.
SELECT * FROM Orders
WHERE order_date >= '2026-11-01' AND order_date < '2026-12-01';

-- Find customers whose names start with 'A
SELECT * FROM Customers
WHERE customer_name LIKE 'A%';

-- Update the stock quantity of a particular product.
UPDATE Products SET stock = stock + 50 WHERE product_id = 1;

-- Delete cancelled test orders.
SET SQL_SAFE_UPDATES = 0;
START TRANSACTION;
DELETE FROM Orders WHERE order_status = 'Cancelled';
SELECT COUNT(*) AS orders_left_after_delete FROM Orders;
ROLLBACK;
SET SQL_SAFE_UPDATES = 1;