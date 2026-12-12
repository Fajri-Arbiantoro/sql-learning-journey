-- Use case 3: Time gap analysis

-- Find the number of days between each order and previous order

SELECT 
    OrderID,
    OrderDate AS CurrentOrderDate,
    LAG(OrderDate) OVER(ORDER BY OrderDate) AS PrevOrderDate,
    DATEDIFF(DAY, LAG(OrderDate) OVER(ORDER BY OrderDate), OrderDate) AS DaysBetweenPrevOrder
FROM Sales.Orders