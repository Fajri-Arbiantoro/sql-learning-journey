-- Window NTILE
-- Divides the rows into a specified number of approximately equal groups (Buckets)
-- NTILE(2) OVER(ORDER BY Sales DESC)
-- Number of rows / Number of buckets

SELECT 
    OrderID,
    Sales,
    NTILE(1) OVER(ORDER BY Sales DESC) AS OneBucket,
    NTILE(2) OVER(ORDER BY Sales DESC) AS TwoBucket,
    NTILE(3) OVER(ORDER BY Sales DESC) AS ThreeBucket,   -- Larger groups comes first
    NTILE(4) OVER(ORDER BY Sales DESC) AS FourBucket
FROM Sales.Orders;

-- NTILE use case

-- Data segmentation
-- Divides a dataset into distinct subsets based on certain criteria
-- Segment all orders into 3 categories; high, medium, and low sales
SELECT 
    *,
    CASE 
        WHEN Buckets = 1 THEN 'HIGH'
        WHEN Buckets = 2 THEN 'MEDIUM'
        WHEN Buckets = 3 THEN 'LOW'
        ELSE 'UNKNOWN'
    END AS SalesSegmentation
FROM(
    SELECT 
        OrderID,
        Sales,
        NTILE(3) OVER(ORDER BY Sales DESC) AS Buckets
    FROM Sales.Orders
)rb;

-- Load balancing
-- In order to export the data divide the orders into two groups

SELECT
    NTILE(2) OVER(ORDER BY OrderID ASC) AS Buckets,
    *
FROM Sales.Orders;