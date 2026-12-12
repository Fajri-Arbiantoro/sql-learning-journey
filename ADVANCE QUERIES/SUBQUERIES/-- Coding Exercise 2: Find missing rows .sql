-- Coding Exercise 2: Find missing rows with NOT EXISTS

-- Task: the customers who never ordered a product of the category 'Clothing'
-- Other tables: Sales.Orders, Sales.Products

SELECT 
    c.CustomerID,
    c.FirstName,
    c.Country 
FROM Sales.Customers AS c
WHERE NOT EXISTS (SELECT 1
                    FROM Sales.Products AS p
                    INNER JOIN Sales.Orders AS o
                    ON p.ProductID = o.ProductID
                    WHERE Category ='Clothing'
                    AND c.CustomerID = o.CustomerID)
ORDER BY c.CustomerID;