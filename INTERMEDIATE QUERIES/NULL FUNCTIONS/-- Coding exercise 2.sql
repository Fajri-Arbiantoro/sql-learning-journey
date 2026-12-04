-- Coding exercise 2
-- Replace missing values with COALESCE
-- One invoice per order: a customer name and one address
-- Other table: Sales.Customers

SELECT
    o.OrderID,
    COALESCE(c.LastName, c.FirstName) AS CustomerName,
    COALESCE(NULLIF(o.BillAddress,''), o.ShipAddress, 'unknown') AS InvoiceAddress
FROM Sales.Orders AS o  
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID ASC;

select * from sales.orders