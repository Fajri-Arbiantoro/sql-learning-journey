-- Execution Plan

SELECT *
FROM FactResellerSales_HP
ORDER BY SalesOrderNumber

/* Estimated vs Actual plan: if the predictions don't match the actual execution plan this indicate issues like innacurate
statistics or outdated indexes, leading to poor performance */

/* Types of Scan
        Table Scan: Reads every row in a table (worst)
        Index Scan: Reads all entries in an index to find results 
        Index Seek: Quickly locates specific rows in an index (best)