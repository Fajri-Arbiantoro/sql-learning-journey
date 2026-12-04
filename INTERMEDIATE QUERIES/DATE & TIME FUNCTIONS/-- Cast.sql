-- Cast
-- Convert a value to a specified data type
-- CAST(value as data_type)

-- Example

SELECT
CAST('123' AS INT) AS [String to INT],
CAST(123 AS VARCHAR) AS [INT to String],
CAST('2025-08-20' AS DATE) AS [String to Date],
CAST('2025-08-20' AS DATETIME2) AS [String to Datetime];

-- DateTime to Date

 SELECT
    CreationTime,
    CAST(CreationTime AS DATE) AS Date
FROM Sales.Orders;