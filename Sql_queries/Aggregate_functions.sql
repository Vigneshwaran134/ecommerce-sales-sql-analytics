-- Calculate total revenue
SELECT SUM(amount) as Total_Revenue FROM Payments 
WHERE payment_status = 'success';

-- Find the average product price.
SELECT AVG(price) as Average_Price
FROM Products;

-- Count the total number of orders
SELECT COUNT(*) AS total_orders FROM Orders;

--  Find the highest-selling product
SELECT
    pr.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM Products pr
INNER JOIN Order_Items oi
    ON pr.product_id = oi.product_id
GROUP BY pr.product_name
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- Calculate total sales category-wise

SELECT pr.category,SUM(p.amount) AS total_sales
FROM Products pr
INNER JOIN Order_Items oi
    ON pr.product_id = oi.product_id
INNER JOIN Payments p
    ON oi.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY pr.category
ORDER BY total_sales DESC;

-- Find the total orders placed by each customer

SELECT c.customer_name, count(o.order_id)as Total_Orders
FROM Customers c
INNER JOIN Orders o
 ON c.customer_id = o.customer_id
  WHERE o.order_status = 'Delivered'
 GROUP BY c.customer_name
 ORDER BY Total_Orders ;
 