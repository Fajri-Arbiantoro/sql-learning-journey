-- DATENAME
-- Returns the name of a specific part of a date
-- DATENAME(part, date)         identical to datepart syntax, the only difference is we get (stored) string value as the result

SELECT
    OrderID,
    CreationTime,
    DATENAME(MONTH, CreationTime) AS Month,
    DATENAME(WEEKDAY, CreationTime) AS Day      -- In order to get the name, use WEEKDAY
FROM Sales.Orders