-- Joining Data

-- ============================================================================
-- Tip 8: Understand the speed of JOINs and use INNER JOIN when possible
-- ============================================================================

-- Best performance
SELECT 
    c.FirstName,
    o.OrderID
FROM Sales.Customers AS c
INNER JOIN Sales.Orders AS o  
ON c.CustomerID = o.CustomerID

-- Slightly lower performance
SELECT 
    c.FirstName,
    o.OrderID
FROM Sales.Customers AS c
RIGHT JOIN Sales.Orders AS o
ON c.CustomerID = o.CustomerID

SELECT 
    c.FirstName,
    o.OrderID
FROM Sales.Customers AS c
LEFT JOIN Sales.Orders AS o
ON c.CustomerID = o.CustomerID;

-- Worst performance
SELECT 
    c.FirstName,
    o.OrderID
FROM Sales.Customers AS c
OUTER JOIN Sales.Orders AS o
ON c.CustomerID = o.CustomerID

-- ============================================================================
-- Tip 9: Use explicit JOIN (ANTI JOIN) Instead of implicit JOIN (Non-ANTI JOIN)
-- ============================================================================

-- Bad practice
SELECT o.OrderID, c.FirstName
FROM Sales.Customers c, Sales.Orders o  
WHERE c.CustomerID = o.CustomerID

-- Good practice
SELECT o.OrderID, c.FirstName 
FROM Sales.Customers c
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID

-- ============================================================================
-- Tip 10: Make sure to index the columns used in the ON clause
-- ============================================================================

SELECT o.OrderID, c.FirstName 
FROM Sales.Customers c
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID

CREATE NONCLUSTERED INDEX IX_Orders_CustomerID ON Sales.Orders (CustomerID)

-- ============================================================================
-- Tip 11: Filter before Joining (Big Tables)
-- ============================================================================

-- Filter after join (WHERE)
SELECT c.FirstName, o.OrderID 
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered'

-- Filter during join (ON)
SELECT c.FirstName, o.OrderID 
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID
AND o.OrderStatus = 'Delivered'

-- Filter before join (SUBQUERY)
SELECT c.FirstName, o.OrderID 
FROM Sales.Customers c  
INNER JOIN (SELECT OrderID, CustomerID FROM Sales.Orders WHERE OrderStatus = 'Delivered') o
ON c.CustomerID = o.CustomerID

-- ============================================================================
-- Tip 12: Aggregate before Joining (Big Tables)
-- ============================================================================

-- Best practice for Small-Medium Tables
-- Grouping and Joining
SELECT c.CustomerID, c.FirstName, COUNT(o.OrderID) AS OrderCount
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName

-- Best practice for Big Tables
-- Pre-Aggregated Subquery
SELECT c.CustomerID, c.FirstName, o.OrderCount
FROM Sales.Customers c  
INNER JOIN (
    SELECT CustomerID, COUNT(OrderID) AS OrderCount
    FROM Sales.Orders
    GROUP BY CustomerID
)o
ON c.CustomerID = o.CustomerID

-- Bad practice
-- Correlated subquery
SELECT 
    c.CustomerID,
    c.FirstName,
    (SELECT COUNT(o.OrderID)
    FROM Sales.Orders o
    WHERE o.CustomerID = c.CustomerID) AS OrderCount
FROM Sales.Customers c

-- ============================================================================
-- Tip 13: Use UNION instead of OR in JOINs
-- ============================================================================

-- Bad practice
SELECT o.OrderID, c.CustomerID 
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID
OR c.CustomerID = o.SalesPersonID

-- Best practice
SELECT o.OrderID, c.CustomerID 
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID
UNION
SELECT o.OrderID, c.CustomerID 
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.SalesPersonID

-- ============================================================================
-- Tip 14: Check for Nested Loops and USE SQL Hints
-- ============================================================================

SELECT o.OrderID, c.FirstName
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID

-- Good practice for having big table & small table
SELECT o.OrderID, c.FirstName
FROM Sales.Customers c  
INNER JOIN Sales.Orders o  
ON c.CustomerID = o.CustomerID
OPTION (HASH JOIN)

-- ============================================================================
-- Tip 15: Use UNION ALL instead of UNION | if duplicates are acceptable
-- ============================================================================

-- Bad practice
SELECT CustomerID FROM Sales.Orders
UNION 
SELECT CustomerID FROM Sales.OrdersArchive

-- Best practice
SELECT CustomerID FROM Sales.Orders
UNION ALL
SELECT CustomerID FROM Sales.OrdersArchive

-- ============================================================================
-- Tip 16: Use UNION ALL + DISTINCT instead of UNION | if duplicates unacceptable
-- ============================================================================

-- Bad practice
SELECT CustomerID FROM Sales.Orders
UNION 
SELECT CustomerID FROM Sales.OrdersArchive

-- Best practice
SELECT DISTINCT CustomerID
FROM(
    SELECT CustomerID FROM Sales.Orders
    UNION ALL
    SELECT CustomerID FROM Sales.OrdersArchive
) AS CombinedData