-- Window DENSE_RANK
-- Assign a rank to each row, handles ties, it doesnt leaves gaps in the ranking

-- Rank the orders based on their sales from highest to lowest

SELECT 
    OrderID,
    ProductID,
    Sales,
    DENSE_RANK() OVER(ORDER BY Sales DESC) AS SalesRank_Dense
FROM Sales.Orders;