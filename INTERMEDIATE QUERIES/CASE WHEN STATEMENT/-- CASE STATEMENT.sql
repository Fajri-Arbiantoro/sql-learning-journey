-- CASE STATEMENT
-- Evaluates a list of conditions and returns a value when the first condition is met
/*  CASE 
        WHEN condition1 (is met) THEN result1       -- the order of condition is important
        WHEN condition2 THEN result2  
        ...
        ELSE result     (optional)
    END 
*/
-- Main purpose: Data transformation

/* Use case: Categorizing data
group the data into different categories based on certain conditions */

/* Generate report showing the total sales for each category:
High if the sales > 50 
Medium if the sales between 20 and 50
Low if the sales is equal or lower than 20
sort highest to lowest */

SELECT
    Category,
    SUM(Sales) AS TotalSales
FROM(
    SELECT 
    OrderID,
    Sales,
    CASE 
        WHEN Sales > 50 THEN 'High'     -- Data type of result must be matching (in this example is string value)
        WHEN Sales > 20 THEN 'Medium'
        ELSE 'Low'
    END AS Category
FROM Sales.Orders
)t                                      -- The name alias for subquery. SQL server needs it. Any name works
GROUP BY Category
ORDER BY TotalSales DESC;
