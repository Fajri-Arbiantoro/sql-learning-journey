-- Use case 2: Assign unique IDs

-- Assign unique IDs to the rows of the 'Orders Archive' table

SELECT 
    ROW_NUMBER() OVER (ORDER BY OrderID, OrderDate ASC) AS UniqueID,
    *
FROM Sales.OrdersArchive;