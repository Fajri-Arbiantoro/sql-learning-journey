-- How to create INDEX
-- CREATE [CLUSTERED | NONCLUSTERED] INDEX index_name ON table_name (column1, column2, ...) Default nonclustered

-- Create new table
SELECT *
INTO Sales.DBCustomers
FROM Sales.Customers;

-- Create clustered index
CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID 
ON Sales.DBCustomers (CustomerID);

-- Create non-clustered index
CREATE NONCLUSTERED INDEX idx_DBCustomers_LastName 
ON Sales.DBCustomers (LastName);