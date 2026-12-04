-- Data Aggregations
-- Formatting use case
-- Report sales by month

SELECT
    FORMAT(OrderDate, 'MMM yy') AS Month,
    COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM yy');