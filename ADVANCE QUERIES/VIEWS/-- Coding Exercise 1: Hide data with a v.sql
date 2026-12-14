-- Coding Exercise 1: Hide data with a view
-- Task: a view for the agency, without the score and without the customers below 500

CREATE VIEW Sales.V_Customers_Agency AS
    SELECT 
        CustomerID,
        FirstName,
        LastName,
        Country
    FROM Sales.Customers
    WHERE Score >= 500 OR Score IS NULL;
    
SELECT *
FROM Sales.V_Customers_Agency
ORDER BY CustomerID ASC;

