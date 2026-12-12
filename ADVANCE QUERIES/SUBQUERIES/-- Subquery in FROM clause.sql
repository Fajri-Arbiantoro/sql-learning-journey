-- Subquery in FROM clause
-- Used as temporary table for the main query
/* SELECT 
        column 1,
        column 2                        
   FROM (
        SELECT
            column
        FROM Table 1 
    WHERE condition) AS alias */        -- Subquery

-- Find the products that have a price higher than the average of all products

-- MAIN QUERY
SELECT
    * 
FROM(
-- SUBQUERY
    SELECT 
        ProductID,
        Price,
        AVG(Price) OVER() AS AvgPrice
    FROM Sales.Products
)rb  
WHERE Price > AvgPrice;

-- Rank customers based on their total amount of sales

SELECT
    *,
    RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
FROM(
    SELECT 
        CustomerID,
        SUM(Sales) AS TotalSales
    FROM Sales.Orders
    GROUP BY CustomerID
)rb;

