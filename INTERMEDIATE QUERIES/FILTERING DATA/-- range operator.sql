-- range operator
-- BETWEEN, checks if a value within a range
-- retrieve all customers whose score falls in the range between 100 and 500

SELECT *
FROM customers
WHERE score BETWEEN 100 AND 500

-- another way

SELECT *
FROM customers
WHERE score >= 100 AND score <= 500

