/* find average score for each country considering only customers with score not equal to zero 
and return only countries with average score > 430 */

SELECT  
    country,
    AVG(score) AS AVG_SCORE
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430

