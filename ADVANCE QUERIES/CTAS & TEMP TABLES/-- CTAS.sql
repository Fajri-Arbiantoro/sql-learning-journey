-- CTAS 
-- Create Table AS Select
-- Create a new table based on the result of an SQL query
/* CREATE TABLE NAME AS
(
    SELECT
    FROM
    WHERE
) MySQL, Postgres, Oracle server */

/* SELECT 
    INTO
    FROM
    WHERE*/ -- SQL SERVER

-- Find total number of orders for each month

SELECT 
    DATENAME(month, OrderDate) AS OrderMonth,
    COUNT(OrderID) AS TotalOrders
INTO Sales.MonthlyOrders
FROM Sales.Orders
GROUP BY DATENAME(month, OrderDate);

