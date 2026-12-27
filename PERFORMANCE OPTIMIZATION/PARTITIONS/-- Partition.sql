-- Partition

-- Step 1: Create a partition function

CREATE PARTITION FUNCTION PartitionByYear (DATE)
AS RANGE LEFT FOR VALUES ('2023-12-31', '2024-12-31', '2025-12-31');

-- Query lists all existing partition function

SELECT 
    name,
    function_id,
    type,
    type_desc,
    boundary_value_on_right
FROM sys.partition_functions;

-- Step 2: Create filegroups 
-- Logical container of one or more data files to help organize partitions

ALTER DATABASE SalesDB ADD FILEGROUP FG_2023;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026;

-- Query lists all existing filegroups

SELECT *
FROM sys.filegroups
WHERE type = 'FG';

-- Step 3: Add .ndf files to each filegroup

ALTER DATABASE SalesDB ADD FILE 
(
    NAME = P_2023, -- Logical Name
    FILENAME = '/var/opt/mssql/data/P_2023.ndf'
) TO FILEGROUP FG_2023;

ALTER DATABASE SalesDB ADD FILE 
(
    NAME = P_2024, -- Logical Name
    FILENAME = '/var/opt/mssql/data/P_2024.ndf'
) TO FILEGROUP FG_2024;

ALTER DATABASE SalesDB ADD FILE 
(
    NAME = P_2025, -- Logical Name
    FILENAME = '/var/opt/mssql/data/P_2025.ndf'
) TO FILEGROUP FG_2025;

ALTER DATABASE SalesDB ADD FILE 
(
    NAME = P_2026, -- Logical Name
    FILENAME = '/var/opt/mssql/data/P_2026.ndf'
) TO FILEGROUP FG_2026;

-- Check

SELECT 
    fg.name AS FileGroupName,
    mf.name AS LogicalFileName,
    mf.physical_name AS PhysicalFilePath,
    mf.size / 128 AS SizeInMB
FROM sys.filegroups AS fg  
JOIN sys.master_files AS mf 
ON fg.data_space_id = mf.data_space_id
WHERE mf.database_id = DB_ID('SalesDB');

-- Step 4: Create partition scheme

CREATE PARTITION SCHEME SchemePartitionByYear
AS PARTITION PartitionByYear
TO (FG_2023, FG_2024, FG_2025, FG_2026);     -- The order is very important

-- Query lists of all partitin scheme

SELECT 
    ps.name AS PartitionSchemeName,
    pf.name AS PartitionFunctionName,
    ds.destination_id AS PartitionNumber,
    fg.name AS FileGroupName
FROM sys.partition_schemes AS ps 
JOIN sys.partition_functions AS pf ON ps.function_id = pf.function_id
JOIN sys.destination_data_spaces AS ds ON ps.data_space_id = ds.partition_scheme_id
JOIN sys.filegroups AS fg ON ds.data_space_id = fg.data_space_id;

-- Step 5: Create a partitioned table

CREATE TABLE Sales.Orders_Partitioned 
(
    OrderID INT,
    OrderDate DATE,
    Sales INT
) ON SchemePartitionByYear (OrderDate);

-- Step 6: Insert data into the partitioned table

INSERT INTO Sales.Orders_Partitioned VALUES (1, '2023-05-15', 100);
INSERT INTO Sales.Orders_Partitioned VALUES (2, '2024-07-20', 50);
INSERT INTO Sales.Orders_Partitioned VALUES (3, '2025-12-31', 20);
INSERT INTO Sales.Orders_Partitioned VALUES (4, '2026-01-01', 100);

-- Check

SELECT * FROM Sales.Orders_Partitioned;

-- Test

SELECT 
    p.partition_number AS PartitionNumber,
    f.name AS PartitionFileGroup,
    p.rows AS NumberOfRows
FROM sys.partitions AS p  
JOIN sys.destination_data_spaces AS dds ON p.partition_number = dds.destination_id
JOIN sys.filegroups AS f ON dds.data_space_id = f.data_space_id
WHERE OBJECT_NAME(p.object_id) = 'Orders_Partitioned';