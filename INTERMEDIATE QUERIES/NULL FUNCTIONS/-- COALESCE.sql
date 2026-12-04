-- COALESCE
-- Returns the first non-null value from a list
-- COALESCE(value1, value2, value3)
-- Unlimited values (slower)
-- Handling NULL: Data Aggregation
-- Find the average scores of the customers 

SELECT
    CustomerID,
    Score,
    COALESCE(Score,0) AS Score2,
    AVG(Score) OVER () AvgScores,      -- OVER: puts average in every row (window functions)
    AVG(COALESCE(Score,0)) OVER () AvgScores2
FROM Sales.Customers;

-- Handling NULL: Mathematical Operations
/* Display the full name of customers in single field by merging their first name and last name
and add 10 bonus points to each customer's score */

SELECT
    CustomerID,
    FirstName,
    LastName,
    FirstName + ' ' + COALESCE(LastName, '') AS FullName,
    Score,
    COALESCE(Score,0) + 10 AS ScoreWithBonus
FROM Sales.Customers;

-- Handling NULL: Sorting Data
-- Sort customer's score from lowest to highest with nulls appearing last
-- Lazy way

SELECT
    CustomerID,
    Score,
    COALESCE(Score, 999999) 
FROM Sales.Customers
ORDER BY  COALESCE(Score, 999999) ASC;

-- Better way

SELECT
    CustomerID,
    Score
FROM Sales.Customers
ORDER BY  CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;