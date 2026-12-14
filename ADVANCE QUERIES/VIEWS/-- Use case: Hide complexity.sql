-- Use case: Hide complexity
-- Provide a view that combines details from orders, product, customers, and employees

CREATE VIEW Sales.V_Order_Details AS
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
)