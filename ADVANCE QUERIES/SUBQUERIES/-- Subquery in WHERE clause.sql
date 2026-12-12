-- Subquery in WHERE clause
-- Used for complex filtering logic and makes query more flexible and dynamic
/* SELECT 
    column 1,
    column 2
FROM table 1
WHERE column = (SELECT column FROM table 2 WHERE condition) */
-- Only scalar subqueries are allowed to be used

-- Find the products that have a price higher than the average price of all products

SELECT 
    Product,
    Price 
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products);