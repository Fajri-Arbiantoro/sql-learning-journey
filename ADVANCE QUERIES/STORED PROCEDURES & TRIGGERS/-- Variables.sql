-- Variables
-- Placeholders used to store values to be used later in the procedure
-- Variables temporarily store and manipulate data during its execution

-- Total customers from Germany = 2
-- Average score from Germany = 425

ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'    -- Default value
AS
BEGIN

-- Step 1: Declare variables
DECLARE @TotalCustomers INT, @AvgScore FLOAT;

-- Step 2: Assign values to variables
    SELECT 
        @TotalCustomers = COUNT(*),
        @AvgScore = AVG(COALESCE(Score,0))
    FROM Sales.Customers
    WHERE Country = @Country;   -- Add semicolon for better readability for each queries

-- Step 3: Use variables
PRINT 'Total customers from ' + @Country + ' ' + ':' + ' ' + CAST(@TotalCustomers AS NVARCHAR);
PRINT 'Average score from ' + @Country + ' ' + ':' + ' ' + CAST(@AvgScore AS NVARCHAR);  -- Print should be a string

-- Find the total number of orders and total sales

SELECT 
    COUNT(OrderID) AS TotalOrders,
    SUM(Sales) AS TotalSales
FROM Sales.Orders AS o 
INNER JOIN Sales.Customers AS c
ON c.CustomerID = o.CustomerID
WHERE c.Country = @Country;        -- Add semicolon for better readability for each queries

END

-- Execute
EXEC GetCustomerSummary @Country = 'USA';
EXEC GetCustomerSummary @Country = 'Germany';