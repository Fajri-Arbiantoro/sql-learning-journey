-- Subquery using ALL operator
-- Checks if a value matches ALL values within a list

-- Find female employees whose salaries are greater than the salaries of all male employees

SELECT 
    EmployeeID,
    FirstName,
    Salary 
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ALL (SELECT Salary FROM Sales.Employees WHERE Gender = 'M');

SELECT FirstName, Salary FROM Sales.Employees WHERE Gender = 'M';