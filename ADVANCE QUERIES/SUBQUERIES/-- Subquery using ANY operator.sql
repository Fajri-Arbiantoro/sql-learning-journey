-- Subquery using ANY operator
/* Checks if a value matches any value within a list. 
Used to check if value is true for AT LEAST one of the value within a list */
/* SELECT 
    column1,
    column2
FROM table1
WHERE column < ANY (SELECT column FROM table1 WHERE condition) */

-- Find the female employees whose salaries are greater than the salaries of any male employees

SELECT 
    EmployeeID,
    FirstName,
    Salary 
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ANY (SELECT Salary FROM Sales.Employees WHERE Gender = 'M');
