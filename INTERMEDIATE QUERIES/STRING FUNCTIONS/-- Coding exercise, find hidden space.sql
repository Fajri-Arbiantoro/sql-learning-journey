-- Coding exercise, find hidden space
-- Orders whose customer name has extra spaces, with the stored name and the clean name
-- Other table: customers

SELECT
    o.order_id,
    c.first_name,
    TRIM(first_name) AS clean_name
FROM orders AS o
INNER JOIN customers as c
ON o.customer_id = c.id
WHERE first_name != TRIM(first_name)
ORDER BY order_id ASC
