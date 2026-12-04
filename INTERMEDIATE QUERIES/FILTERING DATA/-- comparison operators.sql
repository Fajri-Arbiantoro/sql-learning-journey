-- comparison operators
-- retrieve all customers from UK
-- = checks if two values are equal

SELECT *
FROM customers
WHERE country = 'UK'

-- retrieve all customers who are not from UK
-- != check if two values are not equal

SELECT *
FROM customers
WHERE country != 'UK'

-- retrieve all customers with a score greater that 500
-- > checks if a value is greater than another value

SELECT *
FROM customers
WHERE score > 500

-- retrieve all customers with score of 500 or more
-- >= checks if a value greater than or equal to another value

SELECT *
FROM customers
WHERE score >= 500

-- retrieve all customers with score less than 500
-- < checks if a value less than another value

SELECT *
FROM customers
WHERE score < 500

-- retrieve all customers with a score 500 or less
-- <= checks if a value less than or equal to another value

SELECT *
FROM customers
WHERE score <= 500