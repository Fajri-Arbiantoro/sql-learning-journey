-- Coding Exercise 1: Filter with a subquery
-- Task: every order of the products that were ordered 3 times or more

SELECT 
    OrderID,
    ProductID,
    CustomerID,
    Sales 
FROM Sales.Orders
WHERE ProductID IN (SELECT 
                        ProductID 
                        FROM Sales.Orders 
                        GROUP BY ProductID
                        HAVING COUNT(*) >= 3
)
ORDER BY ProductID, OrderID;
