-- find the total score and total number of customers for each country

SELECT  
    country,
    SUM(score) AS TOTAL_SCORE,
    COUNT(id) AS TOTAL_CUSTOMERS
FROM customers
GROUP BY country