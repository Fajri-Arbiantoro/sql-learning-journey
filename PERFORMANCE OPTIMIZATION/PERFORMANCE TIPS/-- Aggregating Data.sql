-- Aggregating Data

-- ============================================================================
-- Tip 17: Use Columnstore Index for aggregations on large table
-- ============================================================================

SELECT CustomerID, COUNT(OrderID) AS OrderCount
FROM Sales.Orders
GROUP BY CustomerID

-- CREATE CLUSTERED COLUMNSTORE INDEX Idx_Orders_Columnstore ON Sales.Orders

-- ============================================================================
-- Tip 18: Pre aggregated data and store it in new table for reporting
-- ============================================================================

SELECT 
    MONTH(OrderDate) AS OrderMonth,
    SUM(Sales) AS TotalSales
INTO Sales.SalesSummary
FROM Sales.Orders
GROUP BY MONTH(OrderDate)