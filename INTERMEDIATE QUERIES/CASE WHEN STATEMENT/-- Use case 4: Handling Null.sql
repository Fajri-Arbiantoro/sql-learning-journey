-- Use case 4: Handling Null
-- Replace NULL with specific value

/* Find the average scores of customers and treat NULLs as 0
and additional provide details such CustomerID & LastName */

SELECT 
    CustomerID,
    LastName,
    Score,
CASE 
    WHEN Score IS NULL THEN 0
    ELSE Score
END AS ScoreClean,
AVG(Score) OVER() AS AVGScore,
AVG(CASE 
        WHEN Score IS NULL THEN 0
        ELSE Score
    END) OVER() AS AVGScoreClean
FROM Sales.Customers;
