-- Step 2: Create trigger on employees table

CREATE TRIGGER trg_AfterInsertEmployee ON Sales.Employees
AFTER INSERT 
AS 
BEGIN 
    INSERT INTO Sales.EmployeeLogs (EmployeeID, LogMessage, LogDate)
    SELECT 
        EmployeeID,
        'New Employee Added =' + CAST(EmployeeID AS VARCHAR),
        GETDATE()
    FROM INSERTED -- Virtual table that holds a copy of the rows that are being inserted into target table
END;