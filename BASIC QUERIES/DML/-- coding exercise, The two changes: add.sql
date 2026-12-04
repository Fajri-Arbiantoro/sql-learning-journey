-- coding exercise, The two changes: add Sofia (no score yet), remove the customers with a score of 0, then show all customers.

INSERT INTO customers (id, first_name, country, score)
VALUES (6,'Sofia', 'UK', NULL);

DELETE FROM customers
WHERE score = 0;

SELECT 
    id,
    first_name,
    country,
    score
FROM customers
ORDER BY ID