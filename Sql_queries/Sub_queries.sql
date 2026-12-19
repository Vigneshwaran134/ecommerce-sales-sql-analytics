-- Find products whose price is greater than the average product price
SELECT * FROM Products
WHERE price > (
SELECT AVG(price) FROM Products);

--  Find customers who placed more orders than the average number of orders per customer

SELECT c.customer_name,COUNT(o.order_id) AS Total_Orders
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id)>(
SELECT AVG(order_count) FROM(
  SELECT COUNT(o.order_id) as order_count
  From Orders o
  GROUP BY customer_id) AS customer_orders
  );
  
  -- Find the second-highest product price
select product_name, price
from products
where price < (
select max(price)
from products)
order by price desc
limit 1;

-- Find customers who have placed at least one order
SELECT c.customer_name,COUNT(o.order_id) AS Total_Orders
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) >1 ;

SELECT c.customer_id, c.customer_name
FROM Customers c
WHERE (
    SELECT COUNT(*)
    FROM Orders o
    WHERE o.customer_id = c.customer_id
) >=1;


-- Find products that have never been ordered.
SELECT product_id, product_name
FROM Products
WHERE product_id NOT IN (
    SELECT product_id
    FROM Order_Items
);
