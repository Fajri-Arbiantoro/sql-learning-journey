-- NULL VS EMPTY VS BLANK
-- NULL: means nothing, unknown
-- EMPTY STRING '': string value has zero characters
-- BLANK SPACE ' ': string value has one or more space characters

-- Dummy data

WITH Orders AS (                            -- CTE
    SELECT 1 Id, 'A' AS Category UNION
    SELECT 2, NULL UNION
    SELECT 3, '' UNION
    SELECT 4, '  ' 
)
SELECT *,
DATALENGTH(Category) AS CategoryLen
FROM Orders;