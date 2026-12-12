-- Standalone CTE
-- Defined and used independently. Runs independently as its self contained and doesnt rely on other CTE or queries.
/* WITH CTE_Name AS 
(
    SELECT
    FROM
    WHERE
)

    SELECT
    FROM CTE_Name
    WHERE */

-- Step 1: Find the total sales per customer

WITH CTE_Total_Sales AS
(
SELECT 
    CustomerID,
    SUM(Sales) AS TotalSales 
FROM Sales.Orders
GROUP BY CustomerID
)
-- MAIN QUERY
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    cts.TotalSales
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON cts.CustomerID = c.CustomerID;