-- LEFT JOIN, returns all rows from left table and only matching from right
-- get all customers with their orders including those without orders

SELECT 
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers  AS c            -- the order of the table is important for left join
LEFT JOIN orders AS o
ON c.id = o.customer_id