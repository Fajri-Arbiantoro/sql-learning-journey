-- Window Functions
-- Provide more details rather than group by
-- Window functions vs Group by

-- Find total sales across all orders

SELECT
    SUM(Sales) AS TotalSales 
FROM Sales.Orders;

-- Find total sales for each product

SELECT 
    ProductID,
    SUM(Sales) AS TotalSales 
FROM Sales.Orders
GROUP BY ProductID;

/* Find the total sales for each product, additionally provide details such
order id and order date */

/* SELECT 
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) AS TotalSales 
FROM Sales.Orders
GROUP BY ProductID */               -- group by limitations: cant do aggregations and provide details at the same time

/* Find the total sales for each product, additionally provide details such
order id and order date */ -- window function

SELECT
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesByProducts  -- window functions returns a result for each row
FROM Sales.Orders


