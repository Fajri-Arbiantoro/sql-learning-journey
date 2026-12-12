-- Window CUME_DIST
-- Cumulative distribution calculates the distribution of data points within a window

-- Find the products that fall within the highest 40% of prices

SELECT 
*,
CONCAT(DistRank * 100, '%') DistRankPct
FROM (
    SELECT 
        Product,
        Price,
        CUME_DIST() OVER(ORDER BY Price DESC) AS DistRank
    FROM Sales.Products
)rb 
WHERE DistRank <= 0.4;
