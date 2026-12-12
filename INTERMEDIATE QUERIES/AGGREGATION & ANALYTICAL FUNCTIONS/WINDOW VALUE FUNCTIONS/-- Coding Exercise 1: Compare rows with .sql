-- Coding Exercise 1: Compare rows with LAG
-- Every order next to the customer's previous quantity, with a label for the direction

SELECT 
*,
CASE 
    WHEN PreviousQuantity IS NULL THEN 'First Order'
    WHEN Quantity > PreviousQuantity THEN 'Up'
    WHEN Quantity < PreviousQuantity THEN 'Down'
    WHEN Quantity = PreviousQuantity THEN 'Same'
END AS Trend
FROM(
SELECT 
    CustomerID,
    OrderID,
    OrderDate,
    Quantity,
    LAG(Quantity) OVER(PARTITION BY CustomerID ORDER BY OrderDate) AS PreviousQuantity
FROM Sales.Orders
)rb
ORDER BY CustomerID, OrderDate ASC;