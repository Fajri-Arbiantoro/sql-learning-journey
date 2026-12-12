-- Coding Exercise 1: Calculate shares with window functions
-- Every order with the salesperson's order count, total sales, and the order's share in percent

SELECT 
    SalesPersonID,
    OrderID,
    Sales,
    COUNT(*) OVER(PARTITION BY SalesPersonID) AS SalesPersonOrders,
    SUM(Sales) OVER(PARTITION BY SalesPersonID) AS SalesPersonSales,
    ROUND(
        CAST(Sales AS float) / SUM(Sales) OVER(PARTITION BY SalesPersonID) * 100, 2) AS SharePercent
FROM Sales.Orders
ORDER BY SalesPersonID, OrderID;