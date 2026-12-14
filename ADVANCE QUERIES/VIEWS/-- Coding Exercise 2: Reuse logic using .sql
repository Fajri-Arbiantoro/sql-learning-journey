-- Coding Exercise 2: Reuse logic using view
-- Task: one view with the total sales per product, then the products below the average product and their gap
-- Other table: Sales.Orders


CREATE VIEW Sales.V_Product_Sales AS
    SELECT 
        p.ProductID,
        p.Product,
        p.Category,
        COALESCE(SUM(o.Sales),0) AS TotalSales
    FROM Sales.Products AS p  
    LEFT JOIN Sales.Orders AS o  
    ON p.ProductID = o.ProductID
    GROUP BY p.ProductID, p.Product, p.Category;
    
SELECT 
    *,
    (SELECT AVG(TotalSales)
    FROM Sales.V_Product_Sales) - TotalSales AS GapToAverage
FROM Sales.V_Product_Sales
WHERE TotalSales < (
    SELECT AVG(TotalSales)
    FROM Sales.V_Product_Sales
)
ORDER BY TotalSales ASC;
