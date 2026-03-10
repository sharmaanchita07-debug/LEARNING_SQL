CREATE DATABASE STORE;        
USE STORE;
CREATE TABLE customers (
		customer_id INT PRIMARY KEY,
        name VARCHAR(10),
        city VARCHAR(10)
        );
INSERT INTO customers
VALUES
(1,'Alice','Mumbai'),   
(2,'Bobb','Delhi'),
(3,'Charlie','Delhi'),
(4,'David','Mumbai');     

CREATE TABLE orders(
		order_id INT,
        customer_id INT,
        amount INT
        );
        
INSERT INTO orders
VALUES
(101,1,500),
(102,1,900),
(103,2,300),
(104,5,700);     

-- INNER JOIN
SELECT *
FROM customers as c
INNER JOIN orders as o
ON c.customer_id = o.customer_id;

-- UNION JOIN 
SELECT *
FROM customers as c
LEFT JOIN orders as o
ON c.customer_id = o.customer_id
UNION
SELECT *
FROM customers as c
RIGHT JOIN orders as o
ON c.customer_id = o.customer_id

-- LEFT EXCLUSIVE JOIN
SELECT *
FROM customers as c
LEFT JOIN orders as o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;  

-- RIGHT EXCLUSIVE JOIN
SELECT *
FROM customers as c
RIGHT JOIN orders as o
ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;



