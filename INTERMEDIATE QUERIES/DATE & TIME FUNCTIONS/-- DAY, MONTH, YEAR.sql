-- DAY, MONTH, YEAR
-- to extract day, month, or year from date

SELECT
    OrderID,
    CreationTime,
    YEAR(CreationTime) AS Year,
    MONTH(CreationTime) AS Month,
    DAY(CreationTime) AS Day
FROM Sales.Orders