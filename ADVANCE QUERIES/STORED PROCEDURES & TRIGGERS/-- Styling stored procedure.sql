-- Styling stored procedure 
-- Use TABS inside BEGIN and END blocks

ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'    -- Default value
AS
BEGIN
    BEGIN TRY
        -- ======================================================================================
        -- Step 1: Declare variables
        -- ======================================================================================
        DECLARE @TotalCustomers INT, @AvgScore FLOAT;
        -- ======================================================================================
        -- Step 2: Prepare & cleanup data
        -- ======================================================================================
        IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
        BEGIN
            PRINT ('Updating NULL scores to 0');
            UPDATE Sales.Customers
            SET Score = 0
            WHERE Score IS NULL AND Country = @Country;
        END

        ELSE
        BEGIN
            PRINT ('No NULL score found')
        END;
        -- =======================================================================================
        -- Step 3: Assign values to variables (Generating reports)
        -- ======================================================================================
            SELECT 
                @TotalCustomers = COUNT(*),
                @AvgScore = AVG(Score)
            FROM Sales.Customers
            WHERE Country = @Country;   -- Add semicolon for better readability for each queries
        -- =======================================================================================
        -- Step 4: Use variables
        -- ======================================================================================
        PRINT 'Total customers from ' + @Country + ' ' + ':' + ' ' + CAST(@TotalCustomers AS NVARCHAR);
        PRINT 'Average score from ' + @Country + ' ' + ':' + ' ' + CAST(@AvgScore AS NVARCHAR);  -- Print should be a string
        -- =======================================================================================
        -- Find the total number of orders and total sales
        -- ======================================================================================
        SELECT 
            COUNT(OrderID) AS TotalOrders,
            SUM(Sales) AS TotalSales
        FROM Sales.Orders AS o 
        INNER JOIN Sales.Customers AS c
        ON c.CustomerID = o.CustomerID
        WHERE c.Country = @Country;        -- Add semicolon for better readability for each queries

    END TRY
    BEGIN CATCH
        -- ======================================================================================
        -- Error handling
        -- ======================================================================================
        PRINT('An error occured.');
        PRINT('Error Message: ' + ERROR_MESSAGE());
        PRINT('Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR));
        PRINT('Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR));
        PRINT('Error Procedure: ' + ERROR_PROCEDURE());
    END CATCH
END


-- Execute
EXEC GetCustomerSummary;