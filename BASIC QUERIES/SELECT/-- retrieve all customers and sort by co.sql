-- retrieve all customers and sort by country then by the highest score 

SELECT *
FROM customers
ORDER BY country ASC, score DESC