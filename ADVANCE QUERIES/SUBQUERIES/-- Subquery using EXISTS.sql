-- Subquery using EXISTS
-- Check if a subquery returns any rows
/* SELECT 
    column1,
    column2
FROM table2
WHERE EXISTS (SELECT 1
               FROM table1
               WHERE table1.id = table2.id) */

-- Show details of orders made by customers from Germany

-- MAIN QUERY
SELECT 
*
FROM Sales.Orders AS o
WHERE EXISTS (SELECT
                1
                FROM Sales.Customers AS c
                WHERE Country = 'Germany'
                AND o.CustomerID = c.CustomerID);