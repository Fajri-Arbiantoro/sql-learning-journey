-- TASK 2
-- Show creation time using the following format
-- Day Wed Jan Q1 2025 12:34:56 PM

SELECT
    OrderID,
    CreationTime,
    'Day ' + FORMAT(CreationTime, 'ddd MMM') +              -- Using + to concatenate 
    ' Q' + DATENAME(QUARTER, CreationTime) + ' ' + 
    FORMAT(CreationTime, 'yyyy hh:mm:ss tt') AS CustomFormat        -- tt for AM/PM indicator
FROM Sales.Orders;