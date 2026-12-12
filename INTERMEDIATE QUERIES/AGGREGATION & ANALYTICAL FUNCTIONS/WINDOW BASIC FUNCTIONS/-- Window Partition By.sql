-- Window Partition By
-- Divides the dataset into windows (partitions)

/* Find the total sales across all orders, additionally provide details such
order id and order date */

SELECT 
    OrderID,
    OrderDate,
    SUM(Sales) OVER() AS TotalSales
FROM Sales.Orders;


/* Find the total sales for each product, additionally provide details such
order id and order date */

SELECT 
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSales
FROM Sales.Orders;

/* Find the total sales across all orders and total sales for each product, additionally provide details such
order id and order date */

SELECT 
    OrderID,
    OrderDate,
    ProductID,
    Sales,
    SUM(Sales) OVER() AS TotalSales,
    SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesByProducts
FROM Sales.Orders;

/* Find the total sales across all orders and total sales for each product and
total sales for each combination of product and order status, additionally provide details such order id and order date */

SELECT 
    OrderID,
    OrderDate,
    ProductID,
    Sales,
    OrderStatus,
    SUM(Sales) OVER() AS TotalSales,
    SUM(Sales) OVER(PARTITION BY ProductID) AS SalesByProducts,
    SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) AS SalesCombine
FROM Sales.Orders;
