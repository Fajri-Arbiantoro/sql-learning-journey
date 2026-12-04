-- Coding exercise SET OPERATORS
-- Guest list from three groups of people, each person once
-- Other tables: Sales.Employees, Sales.Orders

SELECT 
    FirstName,
    LastName
FROM Sales.Customers
WHERE country = 'USA'

UNION 

SELECT 
    FirstName,
    LastName
FROM Sales.Employees
WHERE Department = 'Sales'

UNION

SELECT 
    c.FirstName,
    c.LastName
FROM Sales.Customers AS c 
INNER JOIN Sales.Orders AS o 
ON c.CustomerID = o.CustomerID
WHERE OrderStatus = 'Delivered'
ORDER BY FirstName ASC
