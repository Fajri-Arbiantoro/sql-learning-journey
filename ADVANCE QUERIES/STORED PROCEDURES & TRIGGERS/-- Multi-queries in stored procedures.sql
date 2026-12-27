-- Multi-queries in stored procedures

-- Find the total number of orders and total sales

SELECT 
    COUNT(OrderID) AS TotalOrders,
    SUM(Sales) AS TotalSales
FROM Sales.Orders AS o 
INNER JOIN Sales.Customers AS c
ON c.CustomerID = o.CustomerID
WHERE c.Country = 'USA';
GO
ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'    -- Default value
AS
BEGIN
    SELECT 
        COUNT(*) AS TotalCustomers,
        AVG(COALESCE(Score,0)) AS AvgScore
    FROM Sales.Customers
    WHERE Country = @Country;   -- Add semicolon for better readability for each queries

-- Find the total number of orders and total sales

SELECT 
    COUNT(OrderID) AS TotalOrders,
    SUM(Sales) AS TotalSales
FROM Sales.Orders AS o 
INNER JOIN Sales.Customers AS c
ON c.CustomerID = o.CustomerID
WHERE c.Country = @Country;        -- Add semicolon for better readability for each queries

END

-- Execute stored procedure

EXEC GetCustomerSummary
EXEC GetCustomerSummary @Country = 'Germany'