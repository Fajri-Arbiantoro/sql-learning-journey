-- CROSS JOIN, combines every row from left and every row from right
-- generate all possible combinations of customers and orders
-- some scenarios that might use cross join is relations or testing

SELECT *
FROM customers
CROSS JOIN orders 