-- WINDOW COUNT
-- Returns the number of rows within a window
-- COUNT(*): counts all rows in a table, regardless of whether any values is NULL
-- COUNT(column): counts the number of non NULL values in the column
-- Counts the number of values in a column regardless any data types
-- NOTE: counts total number of rows including the duplicates, not unique values!

-- Find total number of orders

SELECT 
    COUNT(*) AS TotalOrders     -- quick summary of the entire dataset
FROM Sales.Orders;

-- Find total number of orders, provide details such order id and order date

SELECT 
    OrderID,
    OrderDate,
    COUNT(*) OVER() AS TotalOrders
FROM Sales.Orders;

-- Find total orders for each customers, provide details such order id and order date

SELECT
    OrderID,
    OrderDate,
    CustomerID,
    COUNT(*) OVER() AS TotalOrders,
    COUNT(*) OVER(PARTITION BY CustomerID) AS OrdersByCustomer
FROM Sales.Orders

-- Find total number of customers, provide all customer's details

SELECT 
    *,
    COUNT(*) OVER() AS TotalCustomers
FROM Sales.Customers;

-- Find total number of customers, scores for the customers, provide all customer's details

SELECT
    *,
    COUNT(*) OVER() AS TotalCustomers,
    COUNT(Score) OVER() AS TotalScore
FROM Sales.Customers;

-- Check whether the table orders contains any duplicate rows

SELECT
    OrderID,
    COUNT(*) OVER(PARTITION BY OrderID) AS CheckPK  -- expected results = 1 (no duplicate)
FROM Sales.Orders;

-- Using subqueries to check duplicate

SELECT 
    *
FROM (
    SELECT 
        OrderID,
        COUNT(*) OVER(PARTITION BY OrderID) AS CheckPK
FROM Sales.OrdersArchive
)t 
WHERE CheckPK > 1