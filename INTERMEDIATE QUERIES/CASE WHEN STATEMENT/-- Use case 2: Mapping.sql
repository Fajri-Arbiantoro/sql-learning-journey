-- Use case 2: Mapping
-- Transform the values from one form to another
-- Retrieve employee details with gender displayed as full text

SELECT
    EmployeeID,
    FirstName,
    LastName,
    Gender,
CASE 
    WHEN Gender = 'F' THEN 'Female'
    WHEN Gender = 'M' THEN 'Male'
    ELSE 'Not Available'
END AS GenderFullText
FROM Sales.Employees;

-- Retrieve customer details with abbreviated country code

 SELECT
    CustomerID,
    FirstName,
    LastName,
    Country,
CASE 
    WHEN Country = 'Germany' THEN 'DE'
    WHEN Country = 'USA'     THEN 'US'
    ELSE 'Not Available'
END AS CountryAbb
FROM Sales.Customers;