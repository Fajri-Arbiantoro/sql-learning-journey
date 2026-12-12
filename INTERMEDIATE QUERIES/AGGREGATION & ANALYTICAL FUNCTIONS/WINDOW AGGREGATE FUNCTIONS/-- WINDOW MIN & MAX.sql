-- WINDOW MIN & MAX
-- MIN: returns the lowest value within a window
-- MAX: returns the highest value within a window

/* find the highest and lowest sales of all orders, find the highest and lowest sales for each product,
provide details order id and order date */

SELECT 
    OrderID,
    OrderDate,
    Sales,
    MAX(Sales) OVER() AS HighestSales,
    MIN(Sales) OVER() AS LowestSales,
    ProductID,
    MAX(Sales) OVER(PARTITION BY ProductID) AS HighestByProduct,
    MIN(Sales) OVER(PARTITION BY ProductID) AS LowestByProduct
FROM Sales.Orders;

-- Show employees with highest salaries

SELECT 
*
FROM(
    SELECT
        *,
        MAX(Salary) OVER() AS HighestSalary
    FROM Sales.Employees
)t 
WHERE Salary = HighestSalary;

-- Calculate the deviation of each sale from both min and max sales amounts
-- The lower the deviation, the closer the data point is to the extreme (lowest or highest value)
-- Help to evaluate how well a value is performing relative to the extreme (lowest or highest value)

SELECT 
    OrderID, 
    OrderDate,
    ProductID,
    Sales,
    MAX(Sales) OVER() AS HighestSales,
    MIN(Sales) OVER() AS LowestSales,
    Sales - MIN(Sales) OVER() AS DeviationFromMin,  
    MAX(Sales) OVER() - Sales AS DeviationFromMax
FROM Sales.Orders;