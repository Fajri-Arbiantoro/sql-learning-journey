-- Filtered Index
-- An index that includes only rows meeting the specified conditions
-- CREATE [UNIQUE] [NONCLUSTERED] INDEX index_name ON table_name (column1, column2,...) WHERE [Condition]
-- Rules 
    -- Create a filtered index on a clustered index is not allowed
    -- Create a filtered index on a columnstore index is not allowed 

CREATE NONCLUSTERED INDEX idx_Customers_Country
ON Sales.Customers (Country)
WHERE Country = 'USA';                         -- Exactly like the query

SELECT * 
FROM Sales.Customers
WHERE Country = 'USA';               -- Whenever this query is excuted it's gonna be much faster
