-- Window PERCENT_RANK
-- Calculates the relative position of each row

-- Find the products that fall within the highest 40% of prices

SELECT 
*,
CONCAT(DistRank * 100, '%') DistRankPct
FROM (
    SELECT 
        Product,
        Price,
        PERCENT_RANK() OVER(ORDER BY Price DESC) AS DistRank
    FROM Sales.Products
)rb 
WHERE DistRank <= 0.4;