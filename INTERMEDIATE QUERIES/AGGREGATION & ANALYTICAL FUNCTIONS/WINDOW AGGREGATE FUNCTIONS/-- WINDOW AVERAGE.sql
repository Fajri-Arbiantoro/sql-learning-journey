-- WINDOW AVERAGE
-- Returns the average values within a window

-- Find average sales across all orders, average sales for each product, provide details order id and order date

SELECT 
    OrderID,
    OrderDate,
    Sales,
    AVG(Sales) OVER() AS AvgSales,
    ProductID,
    AVG(Sales) OVER(PARTITION BY ProductID) AS AvgSalesByProduct
FROM Sales.Orders;

-- Find average scores of customers, provide details CustomerID and LastName

SELECT 
    CustomerID,
    LastName,
    Score,
    COALESCE(Score,0) AS CustomerScore,
    AVG(Score) OVER() AS AvgScoresWithNull,         -- ignores null and divide by 4
    AVG(COALESCE(Score, 0)) OVER () AS AvgScores
FROM Sales.Customers;

-- Find all orders where sales are higher than the average sales across all orders

SELECT
*
FROM(
    SELECT 
        OrderID,
        ProductID,
        Sales,
        AVG(Sales) OVER() AS AvgSales
    FROM Sales.Orders
)t 
WHERE Sales > AvgSales;