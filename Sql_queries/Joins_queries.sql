-- Display customer names along with their order details
 
 SELECT c.customer_name,o.order_id,o.order_date,o.order_status
 FROM Customers c
 INNER JOIN Orders o
 ON c.customer_id = o.customer_id;
 
 -- Display product names and their quantities sold
 SELECT pr.product_name , SUM(oi.quantity) as Total_quantity
 FROM Products pr
INNER JOIN Order_Items oi
 ON pr.product_id = oi.product_id
 GROUP BY pr.product_name;
 
 -- Find customers who have never placed an order.
 
 SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Display order details along with payment information.
SELECT o.order_date,o.order_id,o.order_status,p.payment_id,
p.payment_method,p.payment_status
FROM Orders o
INNER JOIN Payments p
  ON o.order_id = p.order_id;

-- Generate a complete report containing customer, product, order and payment details.
SELECT
    c.customer_id,c.customer_name,
    o.order_id,o.order_date,o.order_status,
    pr.product_id,pr.product_name,pr.category,pr.price,
    oi.quantity,(pr.price * oi.quantity) AS product_total,
    p.payment_id,p.payment_method,p.amount AS payment_amount,p.payment_status

FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id

INNER JOIN Products pr
    ON oi.product_id = pr.product_id
    
LEFT JOIN Payments p
    ON o.order_id = p.order_id
ORDER BY o.order_date DESC;