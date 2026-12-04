-- FULL ANTI JOIN, returns only row that dont match in either tables
-- find customers withour orders and orders without customers

SELECT *
FROM customers AS c  
FULL JOIN orders AS o  
ON c.id = o.customer_id
WHERE o.customer_id IS NULL OR c.id IS NULL

-- get all customers along with their orders but only for customers who have placed an order without using INNER JOIN

SELECT *
FROM customers AS c  
LEFT JOIN orders AS o                       -- there are many ways to do this task, I can also use FULL JOIN where both customer_id and id IS NOT NULL
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL 