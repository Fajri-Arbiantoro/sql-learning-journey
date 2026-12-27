-- Step 3: Insert new data into employees

SELECT * FROM Sales.EmployeeLogs

INSERT INTO Sales.Employees 
VALUES 
(6, 'Martha', 'Donna', 'HR', '1998-01-12', 'F', 80000, 3)

SELECT * FROM Sales.Employees;