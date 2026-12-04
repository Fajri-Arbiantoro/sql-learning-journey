-- DATETRUNC
-- Truncates the date to the specific part
-- DATETRUNC(part, date) 

SELECT
    OrderID,
    CreationTime,
    DATETRUNC(MINUTE, CreationTime) AS Minute,
    DATETRUNC(DAY, CreationTime) AS Day,
    DATETRUNC(YEAR, CreationTime) AS Year
FROM Sales.Orders;

-- How to use

SELECT
    DATETRUNC(MONTH, CreationTime) AS Creation,
    COUNT(*) AS total_month
FROM Sales.Orders
GROUP BY  DATETRUNC(MONTH, CreationTime);