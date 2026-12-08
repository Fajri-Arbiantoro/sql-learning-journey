-- Coding exercise 2: SUM by status with CASE
-- Units per product: total, delivered and still on the way
-- Other table: Sales.Products

SELECT 
    p.Product,
    SUM(o.Quantity) AS TotalUnits,
    SUM(CASE 
            WHEN o.OrderStatus = 'Delivered' THEN o.Quantity
            ELSE 0
        END) AS DeliveredUnits,
    SUM(CASE 
            WHEN o.OrderStatus = 'Shipped' THEN o.Quantity
            ELSE 0
        END) AS OnTheWayUnits
FROM Sales.Products AS p
INNER JOIN Sales.Orders AS o
ON p.ProductID = o.ProductID
GROUP BY p.Product
ORDER BY p.Product;
        
