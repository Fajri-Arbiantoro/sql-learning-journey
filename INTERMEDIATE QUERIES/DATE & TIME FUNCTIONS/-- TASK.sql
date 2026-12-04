-- TASK 1
-- How many orders were placed each year

SELECT
    YEAR(OrderDate) AS Year,
    COUNT(*) AS Number_of_orders
FROM Sales.Orders
GROUP BY YEAR(OrderDate);

-- How many orders were placed each month

SELECT
    DATENAME(MONTH, OrderDate) AS Month,
    COUNT(*) AS Number_of_orders
FROM Sales.Orders
GROUP BY DATENAME(MONTH, OrderDate)
ORDER BY COUNT(*) ASC;

-- Show all orders that were placed during the month of February

SELECT *
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2;             -- filtering data using integer is faster, avoid using DATENAME, use DATEPART instead
