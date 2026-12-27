-- Coding Exercise 1: Save results with CTAS
-- Task: save the orders where Sales is not Quantity times Price in a new table
-- Other table: Sales.Products

SELECT 
    o.OrderID,
    p.Product,
    o.Quantity,
    p.Price,
    o.Sales,
    o.Quantity * p.Price AS ExpectedSales
INTO Sales.OrderSalesIssues
FROM Sales.Orders AS o  
LEFT JOIN Sales.Products AS p
ON o.ProductID = p.ProductID
WHERE o.Sales !=  o.Quantity * p.Price;

SELECT 
*,
Sales - ExpectedSales AS SalesDifference
FROM Sales.OrderSalesIssues
ORDER BY OrderID ASC;