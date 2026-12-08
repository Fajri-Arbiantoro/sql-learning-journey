-- Use case 3: Quick Form

 SELECT
    CustomerID,
    FirstName,
    LastName,
    Country,
CASE Country                            -- Make sure there's only one columns if using quick form
    WHEN 'Germany' THEN 'DE'
    WHEN  'USA'    THEN 'US'
    ELSE 'Not Available'
END AS CountryAbb
FROM Sales.Customers;