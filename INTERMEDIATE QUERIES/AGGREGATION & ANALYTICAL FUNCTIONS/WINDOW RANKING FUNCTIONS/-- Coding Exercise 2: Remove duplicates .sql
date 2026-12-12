-- Coding Exercise 2: Remove duplicates with ROW_NUMBER
-- Orders and sales per status from the archive, every order counted once

SELECT
    OrderStatus,
    COUNT(OrderID) AS TotalOrders,
    SUM(Sales) AS TotalSales
FROM (
    SELECT
        OrderID,
        OrderStatus,
        Sales,
        ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) AS Flag
    FROM Sales.OrdersArchive
)rb 
WHERE Flag = 1
GROUP BY OrderStatus
ORDER BY OrderStatus ASC;




