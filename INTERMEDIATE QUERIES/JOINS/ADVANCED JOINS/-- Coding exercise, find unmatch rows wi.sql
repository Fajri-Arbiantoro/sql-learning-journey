-- Coding exercise, find unmatch rows with join
-- The coaching list: employees who handled no current order, highest salary first.
-- Other table: Sales.Orders

SELECT 
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    e.Department,
    e.Salary
FROM Sales.Employees AS e  
LEFT JOIN Sales.Orders AS o  
ON e.EmployeeID = o.SalesPersonID
WHERE o.SalesPersonID IS NULL
ORDER BY e.Salary DESC