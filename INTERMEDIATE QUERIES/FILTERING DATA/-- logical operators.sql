-- logical operators
-- AND, all conditions must be true
-- retrieve all the customers who are from USA AND have a score greater than 500

SELECT *
FROM customers
WHERE country = 'USA' AND score > 500

-- OR, at least one condition must be true
-- retrieve all customers who are either from USA OR have a score greater than 500

SELECT *
FROM customers
WHERE country = 'USA' OR score > 500

-- NOT, reverse
-- retrieve all customers with a score NOT less than 500

SELECT *
FROM customers
WHERE NOT score < 500