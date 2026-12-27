-- Monitor Missing Indexes

SELECT 
    fs.SalesOrderNumber,
    dp.EnglishProductName,
    dp.Color 
FROM       FactInternetSales AS fs  
INNER JOIN DimProduct AS dp
ON         fs.ProductKey = dp.ProductKey
WHERE      dp.Color = 'Black'
AND        fs.OrderDateKey BETWEEN 20101229 AND 20101231;

SELECT 
    *
FROM sys.dm_db_missing_index_details        -- Recommendations

-- Evaluate the recommendations before creating any index