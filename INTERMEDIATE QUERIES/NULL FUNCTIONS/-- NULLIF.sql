-- NULLIF
-- Compares two expressions returns: NULL if they are equal, First value if they are not equal
-- NULLIF(Value1, Value2)
-- Find the sales price for each order by dividing the sales by the quantity

SELECT
    OrderID,
    Sales,
    Quantity,
    Sales / NULLIF(Quantity, 0) AS Price            -- In order to get results instead of error
FROM Sales.Orders;