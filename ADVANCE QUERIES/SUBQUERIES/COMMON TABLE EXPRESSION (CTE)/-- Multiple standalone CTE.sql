-- Multiple standalone CTE

-- Step 1: Find the total sales per customer (Standalone CTE)

WITH CTE_Total_Sales AS
(
SELECT 
    CustomerID,
    SUM(Sales) AS TotalSales 
FROM Sales.Orders
GROUP BY CustomerID
)
-- Step 2: Find the last order date for each customer (Standalone CTE)
, CTE_Last_Order AS
(
SELECT 
    CustomerID,
    MAX(OrderDate) AS Last_Order
FROM Sales.Orders
GROUP BY CustomerID
)
-- MAIN QUERY
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    cts.TotalSales,
    clo.Last_Order
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order AS clo 
ON clo.CustomerID = c.CustomerID;

