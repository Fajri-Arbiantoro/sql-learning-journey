-- Convert
-- Converts a date or time value to a different data type & formats the value
-- CONVERT(data_type, value, [,style])  [] optional, default style = 0

SELECT
CONVERT(INT, '123') AS [String to Int CONVERT],
CONVERT(DATE, '2025-08-20') AS [String to DATE CONVERT];

-- DateTime to Date

SELECT
    CreationTime,
    CONVERT(DATE, CreationTime) AS [DateTime to Date CONVERT]
FROM Sales.Orders;

-- DateTime to VARCHAR USA and EURO Standard

SELECT
    CreationTime,
    CONVERT(VARCHAR, CreationTime, 32) AS [USA Std. Style:32],
    CONVERT(VARCHAR, CreationTime, 34) AS [EURO Std. Style:34]
FROM Sales.Orders;