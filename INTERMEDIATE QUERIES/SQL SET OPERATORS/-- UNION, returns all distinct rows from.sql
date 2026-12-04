-- UNION, returns all distinct rows from both queries
-- remove duplicates rows from the result
-- combine data from customers and employees into one table

SELECT 
    FirstName,
    LastName
FROM Sales.Customers

UNION

SELECT 
    FirstName,
    LastName
FROM Sales.Employees
