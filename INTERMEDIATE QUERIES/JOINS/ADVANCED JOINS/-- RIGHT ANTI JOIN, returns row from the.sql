-- RIGHT ANTI JOIN, returns row from the right table that has no match in left
-- get all orders without matching customers

SELECT *
FROM customers AS c 
RIGHT JOIN orders AS o  
ON c.id = o.customer_id
WHERE c.id IS NULL

-- other way using left anti join

SELECT *
FROM orders AS o                            -- swap the orders if using left anti join
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL