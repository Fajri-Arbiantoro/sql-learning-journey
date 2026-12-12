-- Coding Exercise 2: Average over a window frame
-- Every order with its category's average so far and the average of its last 3 orders
-- Other table: Sales.Products

SELECT 
    p.Category,
    o.OrderID,
    o.OrderDate,
    o.Sales,
    ROUND(AVG(o.Sales) OVER(PARTITION BY p.Category ORDER BY OrderDate 
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) , 2) AS AvgSalesSoFar,
    ROUND(AVG(o.Sales)OVER(PARTITION BY p.Category ORDER BY OrderDate
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS AvgSalesLast3
FROM Sales.Orders AS o
LEFT JOIN Sales.Products AS p  
ON o.ProductID = p.ProductID
ORDER BY p.Category, o.OrderDate