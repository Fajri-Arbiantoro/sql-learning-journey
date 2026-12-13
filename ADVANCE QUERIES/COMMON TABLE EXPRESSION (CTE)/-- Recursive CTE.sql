-- Recursive CTE
-- Self-referencing query that repeatedly processes data until a specific condition is met
/* WITH CTE_NAME_1 AS                   -- Anchor Query
(
    SELECT 
    FROM
    WHERE

    UNION OR UNION ALL                -- Sql Server only allows UNION ALL

    SELECT                              -- Recursive Query
    FROM CTE_NAME_1
    WHERE [Break Condition]
) */

-- Generate a sequence of numbers from 1 to 20

WITH Series AS (
-- Anchor query
SELECT 
    1 AS MyNumber
    UNION ALL
-- Recursive query
SELECT 
    MyNumber + 1
FROM Series
WHERE MyNumber < 20
)
-- Main query
SELECT 
    *
FROM Series;
