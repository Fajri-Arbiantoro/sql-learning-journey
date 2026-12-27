-- Basics
-- Step 1: Write a query
-- For US customers, find the total number of customers and average score

SELECT 
    COUNT(*) AS TotalCustomers,
    AVG(COALESCE(Score,0)) AS AvgScore
FROM Sales.Customers
WHERE Country = 'USA';
GO
-- Step 2: Turning the query into a Stored Procedure

CREATE PROCEDURE GetCustomerSummary AS
BEGIN
    SELECT 
        COUNT(*) AS TotalCustomers,
        AVG(COALESCE(Score,0)) AS AvgScore
    FROM Sales.Customers
    WHERE Country = 'USA'   
END
GO
-- Step 3: Execute the Stored Procedure

EXEC GetCustomerSummary;