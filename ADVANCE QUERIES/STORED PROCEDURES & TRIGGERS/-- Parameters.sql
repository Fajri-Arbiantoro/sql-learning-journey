-- Parameters
/* Placeholders used to pass values as input from the caller to the procedure,
allowing dynamic data to be processed */

-- Avoid repetition
-- If you notice repeated code in your project, its a sign that your code can be improved 

ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'    -- Default value
AS
BEGIN
    SELECT 
        COUNT(*) AS TotalCustomers,
        AVG(COALESCE(Score,0)) AS AvgScore
    FROM Sales.Customers
    WHERE Country = @Country   
END;

-- Execute the Stored Procedure

EXEC GetCustomerSummary
@Country = 'Germany'