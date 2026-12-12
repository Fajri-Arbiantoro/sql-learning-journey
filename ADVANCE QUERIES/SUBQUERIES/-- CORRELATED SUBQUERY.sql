-- CORRELATED SUBQUERY
-- A subquery that relies on values from the main query

-- Show all customer details and find the total orders of each customer

-- MAIN QUERY
SELECT 
*,
(SELECT COUNT(*) FROM Sales.Orders AS o WHERE o.CustomerID = c.CustomerID) AS TotalOrders
FROM Sales.Customers AS c;