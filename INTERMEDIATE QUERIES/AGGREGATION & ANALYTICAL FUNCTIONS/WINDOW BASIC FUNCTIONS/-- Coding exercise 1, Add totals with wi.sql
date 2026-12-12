-- Coding exercise 1, Add totals with window functions
-- Every order with the total sales of its country and of the whole company
-- Other table: Sales.Customers

SELECT 
    o.OrderID,
    c.CustomerID,
    c.Country,
    o.Sales,
    SUM(o.Sales) OVER(PARTITION BY c.Country) AS CountrySales,
    SUM(o.Sales) OVER() AS TotalSales
FROM Sales.Orders AS o  
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
ORDER BY c.Country, o.OrderID;

