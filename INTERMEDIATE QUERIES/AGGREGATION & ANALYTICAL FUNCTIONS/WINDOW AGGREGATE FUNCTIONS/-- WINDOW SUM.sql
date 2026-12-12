-- WINDOW SUM
-- Returns the sum values within a window

-- Find total sales across all orders, and total sales for each product, provide details order id and order date

SELECT 
    OrderID,
    OrderDate,
    Sales,
    ProductID,
    SUM(Sales) OVER() AS TotalSales,
    SUM(Sales) OVER(PARTITION BY ProductID) AS SalesByProduct
FROM Sales.Orders;

-- Find the contribution of each product's sales to the total sales
-- Part to whole analysis
-- Product's sale / total sales * 100

SELECT
    OrderID,
    ProductID,
    Sales,
    SUM(Sales) OVER() AS TotalSales,
    SUM(Sales) OVER(PARTITION BY ProductID)/SUM(Sales) OVER() * 100, -- dividing two integers produces an integer, not decimal
    ROUND(CAST(SUM(Sales)OVER(PARTITION BY ProductID) AS Float)/SUM(Sales) OVER() * 100 , 2) AS PercentageOfTotal
FROM Sales.Orders;