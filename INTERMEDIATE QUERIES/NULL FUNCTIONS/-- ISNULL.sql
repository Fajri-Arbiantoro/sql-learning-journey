-- ISNULL
-- Replace "NULL" with specific value
-- ISNULL(value, replacement_value)
-- Limited to two values (faster)
-- Handling NULL: Data Aggregation
-- Find the average scores of the customers 

SELECT
    CustomerID,
    Score,
    ISNULL(Score,0) AS Score2,
    AVG(Score) OVER () AvgScores,      -- OVER: puts average in every row (window functions)
    AVG(ISNULL(Score,0)) OVER () AvgScores2
FROM Sales.Customers;

-- Handling NULL: Mathematical Operations
/* Display the full name of customers in single field by merging their first name and last name
and add 10 bonus points to each customer's score */

SELECT
    CustomerID,
    FirstName,
    LastName,
    FirstName + ' ' + ISNULL(LastName, '') AS FullName,
    Score,
    ISNULL(Score,0) + 10 AS ScoreWithBonus
FROM Sales.Customers;

-- Handlin NULL: Sorting Data
-- Sort customer's score from lowest to highest with nulls appearing last
-- Lazy way

SELECT
    CustomerID,
    Score,
    ISNULL(Score, 999999) 
FROM Sales.Customers
ORDER BY  ISNULL(Score, 999999) ASC;

-- Better way

SELECT
    CustomerID,
    Score
FROM Sales.Customers
ORDER BY  CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;