-- Coding exercise 1
-- Handle NULL in aggregations
-- Every customer with the number of orders and the total sales, 0 for customers without orders
-- Other table: Sales.Orders


SELECT 
    c.CustomerID,
    c.FirstName,
    COUNT(o.OrderID) AS TotalOrders,
    COALESCE(SUM(o.Sales), 0) AS TotalSales
FROM Sales.Customers AS c  
LEFT JOIN Sales.Orders AS o  
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, 
         c.FirstName
ORDER BY COALESCE(SUM(o.Sales), 0) DESC;

