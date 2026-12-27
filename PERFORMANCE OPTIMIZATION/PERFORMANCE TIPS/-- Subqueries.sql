-- Subqueries
-- ============================================================================
-- Tip 19: Subqueries
-- ============================================================================

-- JOIN (Best practice if the performance equal to EXISTS)
SELECT o.OrderID, o.Sales
FROM Sales.Orders o  
INNER JOIN Sales.Customers c  
ON o.CustomerID = c.CustomerID
WHERE c.Country = 'USA'

-- EXISTS (Best practice: Use it for large tables)
SELECT o.OrderID, o.Sales
FROM Sales.Orders o  
WHERE EXISTS (
    SELECT 1
    FROM Sales.Customers c  
    WHERE c.CustomerID = o.CustomerID
    AND c.Country = 'USA'
)

-- IN (Bad practice)
SELECT o.OrderID, o.Sales
FROM Sales.Orders o  
WHERE o.CustomerID IN (
    SELECT CustomerID
    FROM Sales.Customers 
    WHERE Country = 'USA'
)

-- ============================================================================
-- Tip 20: Avoid redundant logic in your query
-- ============================================================================

-- Bad practice
SELECT 
    EmployeeID,
    FirstName,
    'Above Average' AS Status
FROM Sales.Employees
WHERE Salary > (SELECT AVG(Salary) FROM Sales.Employees)
UNION ALL
SELECT 
    EmployeeID,
    FirstName,
    'Below Average' AS Status
FROM Sales.Employees
WHERE Salary < (SELECT AVG(Salary) FROM Sales.Employees)

-- Good practice
SELECT 
    EmployeeID,
    FirstName,
CASE 
    WHEN Salary > AVG(Salary) OVER() THEN 'Above Average'
    WHEN Salary < AVG(Salary) OVER() THEN 'Below Average'
    ELSE 'Average'
END AS Status
FROM Sales.Employees