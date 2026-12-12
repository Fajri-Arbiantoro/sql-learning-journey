-- RANK
-- Assign a rank to each row, it handles ties, it leaves gaps in ranking

-- Rank the orders based on their sales from highest to lowest

SELECT 
    OrderID,
    ProductID,
    Sales,
    RANK() OVER(ORDER BY Sales DESC) AS SalesRank_Rank
FROM Sales.Orders;