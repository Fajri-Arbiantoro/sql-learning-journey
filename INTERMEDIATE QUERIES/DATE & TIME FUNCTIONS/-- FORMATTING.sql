-- FORMATTING
-- Changing the format of a value from one to another. Changing how the data looks like
-- FORMAT(value, format [,culture])     [] optional
-- FORMAT(OrderDate, 'dd/MM/yyyy')      Month must be in capital because it is case sensitive lowercase is for minutes

-- Day

SELECT
    OrderID,
    CreationTime,
    FORMAT(CreationTime, 'dd') AS dd,       -- using this specifier gets two digits
    FORMAT(CreationTime, 'ddd') AS ddd,     -- using this specifier gets the name of the day (short)
    FORMAT(CreationTime, 'dddd') AS ddd     -- using this specifier gets full name of the day
FROM Sales.Orders;

-- Month

SELECT
    OrderID,
    CreationTime,
    FORMAT(CreationTime, 'MM') AS MM,
    FORMAT(CreationTime, 'MMM') AS MMM,
    FORMAT(CreationTime, 'MMMM') AS MMMM
FROM Sales.Orders;

-- Region FORMAT

SELECT 
    OrderID,
    CreationTime,
    FORMAT(CreationTime, 'MM-dd-yyyy') AS USA_Format,       -- USA format
    FORMAT(CreationTime, 'dd-MM-yyyy') AS EURO_Format
FROM Sales.Orders;