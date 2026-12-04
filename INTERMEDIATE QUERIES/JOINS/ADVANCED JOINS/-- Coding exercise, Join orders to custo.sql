-- Coding exercise, Join orders to customers
-- The finance list: every order from 2021-04-05 on, with the customer's name and country, oldest first.
-- Other table: customers

SELECT 
    o.order_id,
    o.order_date,
    o.sales,
    c.first_name,
    c.country
FROM orders AS o 
LEFT JOIN customers AS c
ON o.customer_id = c.id 
WHERE o.order_date >= '2021-04-05'
ORDER BY o.order_date ASC
