-- EOMONTH
-- Returns the last day of a month 
-- EOMONTH(date)

SELECT
    OrderID,
    CreationTime,
    EOMONTH(CreationTime) AS end_of_month
FROM Sales.Orders