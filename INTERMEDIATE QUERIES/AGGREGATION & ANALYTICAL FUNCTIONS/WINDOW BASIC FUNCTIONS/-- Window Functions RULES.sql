-- Window Functions RULES
-- First rule
-- Window functions can be used ONLY in SELECT and ORDER BY clauses
-- Window functions cant be used to filter data (WHERE clause)

-- Example
SELECT 
    OrderID,
    OrderDate,
    OrderStatus,
    Sales,
    SUM(Sales) OVER(PARTITION BY OrderStatus) AS TotalSales
FROM Sales.Orders
ORDER BY SUM(Sales) OVER(PARTITION BY OrderStatus) DESC;

-- Second rule
-- Nesting window functions is not allowed

-- Example

SELECT 
    OrderID,
    OrderDate,
    OrderStatus,
    Sales,
    SUM(SUM(Sales) OVER(PARTITION BY OrderStatus)) OVER(PARTITION BY OrderStatus) AS TotalSales     -- Not allowed
FROM Sales.Orders;

-- Third rule
-- SQL execute window functions after WHERE clause

-- Example
-- Find the total sales for each order status, only for two products; 101 and 102

SELECT 
    OrderID,
    OrderDate,
    OrderStatus,
    ProductID,
    Sales,
    SUM(Sales) OVER(PARTITION BY OrderStatus) AS TotalSales
FROM Sales.Orders
WHERE ProductID IN (101,102);

-- Fourth rule
-- Window function can only be used together with GROUP BY in the same query, ONLY if the same columns are used

-- Example
-- Rank customers based on their total sales 

SELECT 
    CustomerID,
    SUM(Sales) AS TotalSales,
    RANK() OVER(ORDER BY SUM(Sales) DESC) AS RankCustomers
FROM Sales.Orders
GROUP BY CustomerID;
