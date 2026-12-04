-- INNER JOIN, returns only matching rows from both tables
-- get all the customers along with their orders but only for customers who have placed an order

SELECT 
    id,                   -- if both table have the same column name write it as tablename.column
    first_name,
    order_id,
    sales
FROM customers
INNER JOIN orders
ON id = customer_id

-- best practice

SELECT
    customers.id,
    customers.first_name,
    orders.order_id,
    orders.sales
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id

-- using alias for table name

SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.sales 
FROM customers AS c  
INNER JOIN orders as o 
ON c.id = o.customer_id