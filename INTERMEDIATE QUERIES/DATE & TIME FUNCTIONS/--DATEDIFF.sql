--DATEDIFF
-- Find the difference between two dates-
-- DATEDIFF(part, start_date, end_date)

-- Calculate the age of employees

SELECT 
    EmployeeID,
    BirthDate,
    DATEDIFF(YEAR, BirthDate, GETDATE()) AS Age
FROM Sales.Employees;