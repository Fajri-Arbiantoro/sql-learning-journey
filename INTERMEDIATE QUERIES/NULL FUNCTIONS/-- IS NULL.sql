-- IS NULL
-- Returns TRUE if the value IS NULL, otherwise it returns FALSE
-- Value IS NULL
-- Use case: Filtering Data, search missing information
-- Identify the customers who have no scores

SELECT *
FROM Sales.Customers
WHERE Score IS NULL;

-- Use case: Anti Joins, find the unmatched rows between two tables
-- List all details for customers who have not placed any orders

 SELECT
    c.*,
    o.OrderID
FROM Sales.customers AS c
LEFT JOIN Sales.orders AS o  
ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;

