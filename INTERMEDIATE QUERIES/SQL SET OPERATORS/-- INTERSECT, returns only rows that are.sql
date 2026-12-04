-- INTERSECT, returns only rows that are in common in both queries
-- find all employees who are also cutomers

SELECT
    FirstName,
    LastName
FROM Sales.Employees

INTERSECT

SELECT
    FirstName,
    LastName
FROM Sales.Customers
