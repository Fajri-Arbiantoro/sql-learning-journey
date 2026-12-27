-- How to create Columnstore Index
-- CREATE [CLUSTERED | NONCLUSTERED] [COLUMNSTORE] INDEX index_name ON table_name (column1, column2, ...)

CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomers_CS 
ON Sales.DBCustomers                -- Specifying column is not allowed

