# SQL INDEX notes

Part 28 of my SQL learning journey (SQL course on Udemy, SQL Server).

## What is an index?

A data structure that provides quick access to data, optimizing the speed of your queries.

| Group | Types |
|---|---|
| Structure | Clustered, Non-clustered |
| Storage | Rowstore, Columnstore |
| Functions | Unique, Filtered |

**Page:** the smallest unit of data storage in a database (8 KB). It stores anything (data, metadata, indexes, etc.). Types: data page and index page.

## Clustered vs non-clustered

| | Clustered | Non-clustered |
|---|---|---|
| Definition | Physically sorts and stores rows | Separate structure with pointers to the data |
| Number per table | One | Multiple |
| Read performance | Faster | Slower |
| Write performance | Slower, due to potential data reordering | Faster, since physical data order is unaffected |
| Storage | More storage efficient | Requires additional storage space |
| Use case | Unique column, not frequently modified column, range queries | Columns frequently used in search conditions and joins, exact match queries |

## Creating an index

```sql
-- Syntax (the default is NONCLUSTERED)
CREATE [CLUSTERED | NONCLUSTERED] INDEX index_name
ON table_name (column1, column2, ...);

-- Create a new table to practice on
SELECT *
INTO Sales.DBCustomers
FROM Sales.Customers;

-- Create a clustered index
CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers (CustomerID);

-- Create a non-clustered index
CREATE NONCLUSTERED INDEX idx_DBCustomers_LastName
ON Sales.DBCustomers (LastName);
```

## Composite index

```sql
-- The query
SELECT *
FROM Sales.DBCustomers
WHERE Country = 'USA' AND Score > 500;

-- The index for it
CREATE NONCLUSTERED INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers (Country, Score);
```

Column order inside the index matters: the query has to filter on the leftmost column (`Country`) to seek the index. The order of the conditions in `WHERE` does not matter.

## Rowstore vs columnstore

| | Rowstore | Columnstore |
|---|---|---|
| Definition | Organizes and stores data row by row | Organizes and stores data column by column |
| Storage | Less efficient | Highly efficient with compression |
| Read and write | Fair speed for both | Fast reads, slow writes |
| Input and output | Lower (retrieves all columns) | Higher (retrieves specific columns) |
| Best for | OLTP (transactions): commerce, banking, financial systems, order processing | OLAP (analytical): data warehouses, business intelligence, reporting, analytics |
| Use case | High-frequency transaction applications, quick access to complete records | Big data analytics, scanning large datasets, fast aggregation |

## Creating a columnstore index

```sql
-- A table can have only one clustered index, so drop the rowstore one first
DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers;

-- Specifying columns is not allowed for a clustered columnstore index
CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomers_CS
ON Sales.DBCustomers;
```

## Heap, rowstore and columnstore copies

```sql
-- Heap: a table without a clustered index
SELECT *
INTO FactInternetSales_HP
FROM FactInternetSales;

-- Rowstore
SELECT *
INTO FactInternetSales_RS
FROM FactInternetSales;

CREATE CLUSTERED INDEX idx_FactInternetSales_RS_PK
ON FactInternetSales_RS (SalesOrderNumber, SalesOrderLineNumber);

-- Columnstore
SELECT *
INTO FactInternetSales_CS
FROM FactInternetSales;

CREATE CLUSTERED COLUMNSTORE INDEX idx_FactInternetSales_CS_PK
ON FactInternetSales_CS;
```

## Unique index

Ensures no duplicate values exist in a specific column.

```sql
-- UNIQUE works with rowstore indexes (not with columnstore)
CREATE UNIQUE [CLUSTERED | NONCLUSTERED] INDEX index_name
ON table_name (column1, ...);
```

## Filtered index

An index that includes only rows meeting the specified condition.

Rules:
- A filtered index cannot be clustered.
- A filtered nonclustered columnstore index is allowed from SQL Server 2016.

```sql
-- Syntax
CREATE [UNIQUE] [NONCLUSTERED] INDEX index_name
ON table_name (column1, column2, ...)
WHERE condition;

-- The filter matches the query
CREATE NONCLUSTERED INDEX idx_Customers_Country
ON Sales.Customers (Country)
WHERE Country = 'USA';

-- This query can use the index
SELECT *
FROM Sales.Customers
WHERE Country = 'USA';
```

## Monitor index usage

Shows which indexes are used often, to optimize performance and storage.

```sql
SELECT
    tbl.name AS TableName,
    idx.name AS IndexName,
    idx.type_desc AS IndexType,
    idx.is_primary_key AS IsPrimaryKey,
    idx.is_unique AS IsUnique,
    idx.is_disabled AS IsDisabled,
    s.user_seeks AS UserSeeks,
    s.user_scans AS UserScans,
    s.user_lookups AS UserLookups,
    s.user_updates AS UserUpdates,
    COALESCE(s.last_user_seek, s.last_user_scan) AS LastRead
FROM sys.indexes AS idx
JOIN sys.tables AS tbl
    ON idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats AS s
    ON s.object_id = idx.object_id
    AND s.index_id = idx.index_id
    AND s.database_id = DB_ID()   -- current database only
ORDER BY tbl.name, idx.name;
```

## Monitor missing indexes

```sql
SELECT
    fs.SalesOrderNumber,
    dp.EnglishProductName,
    dp.Color
FROM FactInternetSales AS fs
INNER JOIN DimProduct AS dp
    ON fs.ProductKey = dp.ProductKey
WHERE dp.Color = 'Black'
    AND fs.OrderDateKey BETWEEN 20101229 AND 20101231;

-- Recommendations
SELECT *
FROM sys.dm_db_missing_index_details
WHERE database_id = DB_ID();      -- current database only
```

Evaluate the recommendations before creating any index.

## Monitor duplicate indexes

```sql
SELECT
    tbl.name AS TableName,
    col.name AS IndexColumn,
    idx.name AS IndexName,
    idx.type_desc AS IndexType,
    COUNT(*) OVER (PARTITION BY tbl.name, col.name) AS ColumnCount
FROM sys.indexes AS idx
JOIN sys.tables AS tbl
    ON idx.object_id = tbl.object_id
JOIN sys.index_columns AS ic
    ON idx.object_id = ic.object_id AND idx.index_id = ic.index_id
JOIN sys.columns AS col
    ON ic.object_id = col.object_id AND ic.column_id = col.column_id
ORDER BY ColumnCount DESC;
```

## Update statistics

```sql
-- When was each statistic updated, and how much has changed since?
SELECT
    SCHEMA_NAME(t.schema_id) AS SchemaName,
    t.name AS TableName,
    s.name AS StatisticName,
    sp.last_updated AS LastUpdate,
    DATEDIFF(day, sp.last_updated, GETDATE()) AS LastUpdateDay,
    sp.rows AS 'Rows',
    sp.modification_counter AS ModificationsSinceLastUpdate
FROM sys.stats AS s
JOIN sys.tables AS t
    ON s.object_id = t.object_id
CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) AS sp
ORDER BY sp.modification_counter DESC;

-- Update statistics on a whole table
UPDATE STATISTICS Sales.Employees;
```

## Monitor fragmentation

- **Reorganize:** light operation, defragments leaf nodes to keep them sorted.
- **Rebuild:** heavy operation, recreates the index from scratch.

`avg_fragmentation_in_percent` shows how out of order the pages are: 0 means no fragmentation, 100 means completely out of order.

```sql
SELECT
    tbl.name AS TableName,
    idx.name AS IndexName,
    s.avg_fragmentation_in_percent,
    s.page_count
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') AS s
INNER JOIN sys.tables AS tbl
    ON s.object_id = tbl.object_id
INNER JOIN sys.indexes AS idx
    ON idx.object_id = s.object_id
    AND idx.index_id = s.index_id
ORDER BY s.avg_fragmentation_in_percent DESC;

-- Reorganize
ALTER INDEX idx_Customers_Country ON Sales.Customers REORGANIZE;

-- Rebuild
ALTER INDEX idx_Customers_Country ON Sales.Customers REBUILD;
```

| Fragmentation | Action |
|---|---|
| Under 10% | No action needed |
| 10 to 30% | Reorganize |
| Over 30% | Rebuild |
