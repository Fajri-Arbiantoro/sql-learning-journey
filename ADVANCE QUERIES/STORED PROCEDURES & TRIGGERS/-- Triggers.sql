-- Triggers
/* Special stored procedures (set of statements) that automatically runs in response to
a specific event on a table or view */
/* 
    CREATE TRIGGER TriggerName ON TableName
    AFTER / INSTEAD OF INSERT, UPDATE, DELETE   -- DML Trigger
    BEGIN
        -- SQL statements go here
    END */
-- Use case: Logging 

-- Step 1: Create log table

CREATE TABLE Sales.EmployeeLogs(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    LogMessage VARCHAR(255),
    LogDate DATE
)
