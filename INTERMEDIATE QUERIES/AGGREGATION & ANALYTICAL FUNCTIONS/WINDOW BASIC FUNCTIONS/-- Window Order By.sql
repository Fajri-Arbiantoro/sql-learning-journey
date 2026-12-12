-- Window Order By
-- Sort the data in a window

/* Rank each order based on their sales from highest to lowest,
additionally provide details such order id and order date */

SELECT 
    OrderID,
    OrderDate,
    Sales,
    RANK() OVER(ORDER BY Sales DESC) AS SalesRank
FROM Sales.Orders;