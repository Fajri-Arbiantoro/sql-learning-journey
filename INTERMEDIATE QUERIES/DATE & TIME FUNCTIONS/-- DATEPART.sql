-- DATEPART
-- returns a specific part of a date as a number
-- DATEPART(part, date)         -- syntax

SELECT
    OrderID,
    CreationTime,
    DATEPART(YEAR, CreationTime) AS Year,
    DATEPART(MONTH, CreationTime) AS Month,
    DATEPART(DAY, CreationTime) AS Day,
    DATEPART(HOUR, CreationTime) AS Hour,
    DATEPART(MINUTE, CreationTime) AS MINUTE,
    DATEPART(QUARTER, CreationTime) AS Quarter,
    DATEPART(WEEK, CreationTime) AS Week
FROM Sales.Orders