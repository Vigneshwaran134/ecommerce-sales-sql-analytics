create database ecommerce_db1;
use ecommerce_db1;

-- Creating Tables

CREATE TABLE Customers (
   customer_id INT PRIMARY KEY,
   customer_name VARCHAR(100) NOT NULL,
   city VARCHAR(50) NOT NULL DEFAULT 'chennai',
   email VARCHAR(100) NOT NULL UNIQUE
   );
CREATE TABLE Products(
   product_id INT PRIMARY KEY, 
   product_name VARCHAR(50) NOT NULL,
   category VARCHAR(30) NOT NULL,
   price DECIMAL(10,2) NOT NULL CHECK (price > 0),
   stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);   
CREATE TABLE Orders(
   order_id INT PRIMARY KEY,
   customer_id INT NOT NULL REFERENCES Customers (customeR_id), 
   order_date   DATE NOT NULL,
   order_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
     CHECK (order_status IN ('Pending','Shipped','Delivered','Cancelled'))
    );
CREATE TABLE Order_Items (
    item_id    INT PRIMARY KEY,
    order_id   INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL CHECK (quantity > 0),
    discount   DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK (discount BETWEEN 0 AND 100),  -- percent
    FOREIGN KEY (order_id)   REFERENCES Orders(order_id)     ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id     INT PRIMARY KEY,
    order_id       INT NOT NULL,
    payment_method VARCHAR(20)  NOT NULL
                   CHECK (payment_method IN ('UPI','Credit Card','Debit Card','Net Banking','Cash on Delivery')),
    amount         DECIMAL(12,2) NOT NULL CHECK (amount >= 0),
    payment_status VARCHAR(20)  NOT NULL DEFAULT 'Pending'
                   CHECK (payment_status IN ('Success','Failed','Pending')),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
);

