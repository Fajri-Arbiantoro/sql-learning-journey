-- Subquery in SELECT clause
-- Used to aggreagte the data side by side with the main query's data, allowing for direct comparison
/* SELECT 
        column 1,
        (SELECT column FROM table1 WHERE condition) AS alias 
    FROM table 1 */
-- Only scalar subqueries are allowed to be used

-- Show the product id, product name, prices, and total number or orders

-- MAIN QUERY
SELECT
    ProductID,
    Product,
    Price,
-- SUBQUERY
    (SELECT COUNT(*) FROM Sales.Orders) AS TotalOrders      -- Use the parentheses to indicates subquery
FROM Sales.Products;

