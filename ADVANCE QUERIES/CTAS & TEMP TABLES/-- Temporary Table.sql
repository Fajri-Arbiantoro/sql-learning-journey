-- Temporary Table
-- Stores intermediate results in temporary storage within the database during the session 
-- The database will drop all temporary tables once the session ends
/* SELECT
    INTO #New_Table         -- Use # otherwise it will create CTAS
    FROM
    WHERE
*/

SELECT 
*
INTO #Orders
FROM Sales.Orders;

SELECT * 
FROM #Orders;