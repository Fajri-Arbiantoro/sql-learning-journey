-- retrieve only 3 customers

SELECT TOP 3 *
FROM customers;


-- retrieve top 3 cutomers with the highest score

SELECT TOP 3 *
FROM customers
ORDER BY score DESC;

-- retrieve the lowest 2 customers by score

SELECT TOP 2 *
FROM customers
ORDER BY score ASC;

