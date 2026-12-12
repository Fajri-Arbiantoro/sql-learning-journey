-- Use case 2: Customer retention analysis
-- Measure customer's behavior and loyalty to help business build strong relationships with customer

-- Analyze customer loyalty by ranking customers based on the average number of days between orders

SELECT 
    CustomerId,
    AVG(DaysUntilNextOrder) AS AvgOrderBetweenNextOrder,
    RANK() OVER(ORDER BY COALESCE(AVG(DaysUntilNextOrder), 9999) ASC) AS CustomerRank
FROM(
    SELECT 
        OrderID,
        CustomerID,
        OrderDate AS CurrentOrder,
        LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) AS NextOrder,
        DATEDIFF(DAY, OrderDate, LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) AS DaysUntilNextOrder
    FROM Sales.Orders
)rb
GROUP BY CustomerID;