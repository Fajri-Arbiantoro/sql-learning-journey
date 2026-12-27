-- Monitor Index Usage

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
    COALESCE(s.last_user_seek, s.last_user_scan) AS LastUpdate
FROM sys.indexes AS idx 
JOIN sys.tables AS tbl 
ON   idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats AS s  
ON   s.object_id = idx.object_id
AND  s.index_id = idx.index_id
ORDER BY tbl.name, idx.name;

-- This allows us to check which indexes are frequently used to optimize performance and storage

