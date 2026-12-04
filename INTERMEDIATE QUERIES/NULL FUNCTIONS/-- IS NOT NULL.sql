-- IS NOT NULL
-- Returns TRUE if value IS NOT NULL, otherwise it returns FALSE
-- Value IS NOT NULL
-- Use case: Filtering Data, search missing information
-- List all customers who have scores

SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL;