-- Use case 3: Identify duplicates

-- Identify duplicate rows in orders archive table and return a clean result without any duplicates
SELECT *
FROM(
    SELECT
    ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) AS rn,  
    *
    FROM Sales.OrdersArchive
)rb 
WHERE rn > 1;
