-- DATEADD
-- Adds or substracts a specific time interval to/from a date
-- DATEADD(part, interval, date)

-- Example

SELECT
    OrderID,
    OrderDate,
    DATEADD(day, -10, OrderDate) AS[Ten Days Before],
    DATEADD(month, 3, OrderDate) AS [Three Months Later],
    DATEADD(year, 2, OrderDate) AS [Two Years Later]
FROM Sales.Orders;