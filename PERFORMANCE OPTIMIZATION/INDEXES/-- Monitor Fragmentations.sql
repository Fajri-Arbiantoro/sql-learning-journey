-- Monitor Fragmentations
-- Methods
        -- Reorganize: Light operation, defragments leaf nodes to keep them sorted
        -- Rebuild: Heavy operation, recreates index from scratch

SELECT *
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED')

/* Look for the avg_fragmentation_in_percent, it indicates how out-of-order pages are within the index
0 means no fragmentations (perfect) and 100 means index is completely fragmented (out of order) */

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

/* When to defragment?
< 10% No Action Needed
10 - 30% Reorganize 
> 30% Rebuild */

-- How to reorganize
ALTER INDEX idx_Customers_Country ON Sales.Customers REORGANIZE;
-- How to rebuild
ALTER INDEX idx_Customers_Country on Sales.Customers REBUILD;
