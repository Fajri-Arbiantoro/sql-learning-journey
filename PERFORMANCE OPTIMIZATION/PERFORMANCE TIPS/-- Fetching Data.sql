-- Fetching Data

-- ==============================================
-- Tip 1: Select only what you need
-- ==============================================

-- Bad practice
SELECT * FROM Sales.Customers

-- Good practice (list only what you need)
SELECT CustomerID, FirstName, LastName FROM Sales.Customers

-- ==============================================
-- Tip 2: Avoid unnecessary DISTINCT & ORDER BY
-- ==============================================

-- Bad practice
SELECT DISTINCT 
    FirstName
FROM Sales.Customers
ORDER BY FirstName

-- Good practice
SELECT 
    FirstName
FROM Sales.Customers

-- ==============================================
-- Tip 3: For exploration purposes, LIMIT ROWS!
-- ==============================================

-- Bad practice
SELECT 
    OrderID,
    Sales 
FROM Sales.Orders

-- Good practice
SELECT TOP 10 
    OrderID,
    Sales 
FROM Sales.Orders