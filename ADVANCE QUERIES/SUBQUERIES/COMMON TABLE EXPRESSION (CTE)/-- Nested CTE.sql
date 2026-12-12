-- Nested CTE
-- CTE inside another CTE
-- A nested CTE uses the result of another CTE, so it can't run independently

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
-- Step 3: Rank customer based on their total sales per customer (Nested CTE)
, CTE_Customer_Rank AS
(
SELECT 
    CustomerID,
    TotalSales,
    RANK() OVER(ORDER BY TotalSales DESC) AS Customer_Rank
FROM CTE_Total_Sales
)
-- Step 4: Segment customers based on their total sales (Nested CTE)
, CTE_Customer_Segments AS
(
SELECT 
    CustomerID,
    TotalSales,
CASE 
    WHEN TotalSales > 100 THEN 'High'
    WHEN TotalSales > 80 THEN 'Medium'
    ELSE 'Low'
END AS Customer_Segments 
FROM CTE_Total_Sales
)
-- MAIN QUERY
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    cts.TotalSales,
    clo.Last_Order,
    ccr.Customer_Rank,
    ccs.Customer_Segments
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order AS clo 
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Rank AS ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Segments AS ccs 
ON ccs.CustomerID = c.CustomerID;
