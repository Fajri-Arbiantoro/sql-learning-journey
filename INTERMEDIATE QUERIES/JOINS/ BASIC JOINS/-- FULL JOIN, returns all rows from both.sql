-- FULL JOIN, returns all rows from both tables
-- get all the customers and their order even if there's no match

SELECT 
    c.id,
    c.first_name,
    o.order_id,
    o.sales 
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id