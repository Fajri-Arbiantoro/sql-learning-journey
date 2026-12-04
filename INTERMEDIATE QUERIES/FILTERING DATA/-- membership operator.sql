-- membership operator
-- IN, checks if a value exist in a list
-- retrieve all customers from either Germany or USA

SELECT *
FROM customers
WHERE country = 'Germany' OR country = 'USA'

-- shorter way using IN
SELECT *
FROM customers
WHERE country IN ('Germany', 'USA')


-- NOT IN
SELECT *
FROM customers
WHERE country NOT IN ('Germany', 'USA')