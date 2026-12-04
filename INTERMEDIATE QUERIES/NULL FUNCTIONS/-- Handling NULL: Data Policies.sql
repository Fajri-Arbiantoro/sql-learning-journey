-- Handling NULL: Data Policies
-- Set of rules that defines how data should be handled
-- 1. Only use NULLs and empty strings, but avoid blank space

WITH Orders AS (                            -- CTE
    SELECT 1 Id, 'A' AS Category UNION
    SELECT 2, NULL UNION
    SELECT 3, '' UNION
    SELECT 4, '  ' 
)
SELECT 
*,
DATALENGTH(Category) AS CategoryLen,
DATALENGTH(TRIM(Category)) AS Policy1
FROM Orders;

-- 2. Only use NULLs and avoid both empty strings and blank spaces
-- Use it during data preparation before inserting into database to optimize storage and performance

WITH Orders AS (                            -- CTE
    SELECT 1 Id, 'A' AS Category UNION
    SELECT 2, NULL UNION
    SELECT 3, '' UNION
    SELECT 4, '  ' 
)
SELECT 
*,
TRIM(Category) AS Policy1,
NULLIF(TRIM(Category), '') AS Policy2      
FROM Orders;

-- 3. Use the default value 'unknown' and avoid using nulls, empty strings, and blank spaces
-- Use it during data preparation before using it in report to improve readability and reduce confusion

WITH Orders AS (                            -- CTE
    SELECT 1 Id, 'A' AS Category UNION
    SELECT 2, NULL UNION
    SELECT 3, '' UNION
    SELECT 4, '  ' 
)
SELECT 
*,
TRIM(Category) AS Policy1,
NULLIF(TRIM(Category), '') AS Policy2,
COALESCE(NULLIF(TRIM(Category), ''), 'Unknown') AS Policy3
FROM Orders;
