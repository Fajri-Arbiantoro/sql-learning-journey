-- Composite Index

-- Example
SELECT 
*
FROM Sales.DBCustomers 
WHERE Country = 'USA' AND Score > 500;

-- Create index
CREATE NONCLUSTERED INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers (Country, Score);      -- The column of index order must match the order in your query