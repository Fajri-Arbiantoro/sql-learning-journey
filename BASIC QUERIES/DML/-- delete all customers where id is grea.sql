-- delete all customers where id is greater than 5

DELETE FROM customers
WHERE id > 5

-- safeguard to make sure all the customers with id greater than 5
SELECT *
FROM customers
WHERE id > 5