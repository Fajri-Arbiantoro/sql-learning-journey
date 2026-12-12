-- Subquery in JOIN
-- Used to prepare the data (filtering or aggregation) before joining with other tables

-- Find all customer details and find total orders for each customer

-- MAIN QUERY
SELECT
    c.*,
    o.TotalOrders
FROM Sales.Customers AS c
        LEFT JOIN(
            SELECT 
            CustomerID,
            COUNT(*) AS TotalOrders
        FROM Sales.Orders
        GROUP BY CustomerID) AS o
ON c.CustomerID = o.CustomerID;