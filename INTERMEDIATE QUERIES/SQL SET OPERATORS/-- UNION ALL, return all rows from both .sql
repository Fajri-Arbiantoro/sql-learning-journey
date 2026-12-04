-- UNION ALL, return all rows from both queries including duplicates
-- combine the data from customers and employees into one table

SELECT
    FirstName,
    LastName
FROM Sales.Customers

UNION ALL

SELECT  
    FirstName,
    LastName
FROM Sales.Employees