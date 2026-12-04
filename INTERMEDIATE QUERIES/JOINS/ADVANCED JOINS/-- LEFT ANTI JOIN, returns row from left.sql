-- LEFT ANTI JOIN, returns row from left table that has no match in right table
-- get all customers who havnet placed any order

SELECT *
FROM customers AS c
LEFT JOIN orders AS o  
ON c.id = o.customer_id            -- there is no LEFT ANTI JOIN, it is used to filter data using WHERE clause
WHERE o.customer_id IS NULL         -- filter the right table