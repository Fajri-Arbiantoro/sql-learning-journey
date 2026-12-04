-- Multi table join
-- Using SalesDB retrieve a list of all orders along with the related customers, product, and employee details
-- For each order displays: order id, customer's name, product name, sales price, sales person's name

SELECT 
    o.OrderID,
    o.Sales,
    c.FirstName AS CustomerFirstName,
    c.LastName AS CustomerLastName,
    p.Product AS ProductName,
    p.Price,
    e.FirstName AS EmployeeFirstName,
    e.LastName AS EmployeeLastName
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers AS c  
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products AS p                       -- ALWAYS join with the MAIN TABLE (Sales.Orders)
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e  
ON o.SalesPersonID = e.EmployeeID



