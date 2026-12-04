-- coding exercise, The fix: Maria gets 500, Martin gets 350, then all customers, highest score first.

UPDATE customers
SET score = 500
WHERE first_name = 'Maria';

UPDATE customers
SET score = 350
WHERE first_name = 'Martin';

SELECT *
FROM customers 
ORDER BY score DESC