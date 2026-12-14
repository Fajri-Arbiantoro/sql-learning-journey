-- Create View

CREATE VIEW Sales.V_Monthly_Summary AS
(
    SELECT 
            DATETRUNC(month, OrderDate) AS OrderMonth,
            SUM(Sales) AS TotalSales,
            COUNT(OrderID) AS TotalOrders,
            SUM(Quantity) AS TotalQuantities
    FROM Sales.Orders
    GROUP BY DATETRUNC(month, OrderDate)
);