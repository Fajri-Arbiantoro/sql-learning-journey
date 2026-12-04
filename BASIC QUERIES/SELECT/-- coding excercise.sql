-- coding exercise
-- The call list: no UK customers, country by country, lowest score first, with a call_status of Open.

SELECT
    first_name,
    country,
    score,
    'Open' AS call_status
FROM customers
WHERE country != 'UK'
ORDER BY country ASC, score ASC

-- The meetup list: countries with at least two active customers, with their total score.

SELECT  
    country,
    COUNT(id) AS active_customers,
    SUM(score) AS total_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING COUNT(id) > 1
ORDER BY SUM(score) DESC 