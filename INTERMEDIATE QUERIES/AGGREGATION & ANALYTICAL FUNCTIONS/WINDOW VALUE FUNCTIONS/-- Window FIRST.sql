-- Window FIRST 
-- Access a value from the first row within a window

-- Find the lowest sales for each product

SELECT 
    OrderID,
    ProductID,
    Sales,
    FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ASC) AS LowestSales
FROM Sales.Orders