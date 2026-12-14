-- Use case 2: Data security
-- Use views to enforce security and protect sensitive data, by hiding columns and/or rows from table
/* Provide a view for EU sales team that combine details from all tables
and exclude data related to the USA*/
-- Row level security

CREATE VIEW Sales.V_Order_Details_EU AS
(
    SELECT 
        o.OrderID,
        o.OrderDate,
        p.Product,
        p.Category,
        COALESCE(c.FirstName,'') + ' ' + COALESCE(c.LastName, '') AS CustomerName,
        c.Country AS CustomerCountry,
        COALESCE(e.FirstName,'') + ' ' + COALESCE(e.LastName,'') AS EmployeeName,
        e.Department,
        o.Sales,
        o.Quantity
    FROM Sales.Orders AS o
    LEFT JOIN Sales.Products AS p
    ON p.ProductID = o.ProductID
    LEFT JOIN Sales.Customers AS c  
    ON c.CustomerID = o.CustomerID
    LEFT JOIN Sales.Employees AS e  
    ON e.EmployeeID = o.SalesPersonID
    WHERE c.Country != 'USA'
);