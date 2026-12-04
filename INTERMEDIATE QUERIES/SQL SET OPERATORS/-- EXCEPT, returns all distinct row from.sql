-- EXCEPT, returns all distinct row from the first query that are not found in the second query
-- called MINUS in other databases
-- find all employees who are not customers at the same time

SELECT
    FirstName,
    LastName
FROM Sales.Employees                    -- the order of queries is important here, based on the question

EXCEPT

SELECT
    FirstName,
    LastName
FROM Sales.Customers                    -- swapping the order of queries will affect the results
