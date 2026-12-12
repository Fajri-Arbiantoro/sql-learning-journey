-- Coding Exercise 1: Rank orders in each product
-- Every order ranked by sales inside its product, for the price review
-- Other table: Sales.Products

SELECT 
    p.Product,
    o.OrderID,
    o.CustomerID,
    o.Sales,
    RANK() OVER(PARTITION BY p.Product ORDER BY o.Sales DESC) AS SalesRank 
FROM Sales.Orders AS o  
LEFT JOIN Sales.Products AS p
ON o.ProductID = p.ProductID
ORDER BY p.Product, SalesRank, o.OrderID ASC;

