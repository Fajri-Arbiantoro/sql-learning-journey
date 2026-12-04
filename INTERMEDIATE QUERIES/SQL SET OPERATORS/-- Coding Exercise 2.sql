-- Coding Exercise 2
-- Customers and the products they bought this year but never before (in the archive)
-- Other tables: Sales.OrdersArchive, Sales.Products

SELECT
    o.CustomerID,
    p.Product 
FROM Sales.Orders AS o  
LEFT JOIN Sales.Products AS p  
ON o.ProductID = p.ProductID

EXCEPT 

SELECT 
    a.CustomerID,
    p.Product
FROM Sales.OrdersArchive AS a
LEFT JOIN Sales.Products AS p
ON a.ProductID = p.ProductID
ORDER BY CustomerID ASC, Product ASC


