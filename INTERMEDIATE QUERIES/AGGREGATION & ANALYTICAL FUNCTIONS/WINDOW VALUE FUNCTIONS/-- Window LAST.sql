-- Window LAST
-- Access a value from the last row within a window
-- Must define window frame
-- LAST_VALUE(expression) OVER(ORDER BY MONTH ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) its a must

-- Find the highest sales for each product

SELECT 
    OrderID,
    ProductID,
    Sales,
    LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales 
    ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) AS HighestSales,
    FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS HighestSales2    -- prefer this one
FROM Sales.Orders