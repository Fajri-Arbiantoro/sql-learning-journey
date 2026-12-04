-- RIGHT JOIN, returns all the rows from right table and only matching from left table
-- get all the customers along with their orders including orders without matching customers

SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.sales 
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id

-- task: get all the customers along with their orders including orders without matching customers (using left join)

SELECT 
    c.id,
    c.first_name,
    o.order_id,
    o.sales 
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id