-- Use case 1: Top/bottom N analysis


-- Find the top highest sales for each product
-- Top N analysis: Analysis the top performers to do targeted marketing

SELECT *
FROM(
    SELECT 
        OrderID,
        ProductID,
        Sales,
        ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS RankByProduct
    FROM Sales.Orders
)rb 
WHERE RankByProduct = 1;

-- Find the lowest 2 customers based on their total sales
-- Bottom N analysis: Help analysis the underperformance to manage risks and to do optimizations

SELECT *
FROM (
    SELECT 
        CustomerID,
        SUM(Sales) AS TotalSales,
        ROW_NUMBER() OVER(ORDER BY SUM(Sales) ASC) AS RankCustomers
    FROM Sales.Orders
    GROUP BY CustomerID
)rb  
WHERE RankCustomers <= 2;