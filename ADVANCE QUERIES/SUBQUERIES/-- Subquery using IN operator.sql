-- Subquery using IN operator
-- Checks whether a value matches any value from a list
/* SELECT 
    column1,
    column2
FROM table1
WHERE column IN (SELECT column FROM table2 WHERE condition) */

-- Show the details of orders made by customer in germany

SELECT 
*
FROM Sales.Orders
WHERE CustomerID IN (SELECT CustomerID FROM Sales.Customers WHERE Country = 'Germany');

 