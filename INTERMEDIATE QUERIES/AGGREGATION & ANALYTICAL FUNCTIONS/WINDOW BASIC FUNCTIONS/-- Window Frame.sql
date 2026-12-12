-- Window Frame
-- Defines a subset of rows within each window that is relevant for the calculation
-- Frame clause can only be used together with order by clause
-- Lower boundary (value) must be BEFORE the higher boundary (value)
-- Default frame: ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
-- NOTE: ORDER BY always use FRAME

SELECT 
    OrderID,
    OrderDate,
    OrderStatus,
    Sales,
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate ASC
    ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) AS TotalSales
FROM Sales.Orders