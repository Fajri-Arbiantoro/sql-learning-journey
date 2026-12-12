-- Coding Exercise 1: Combine summaries with CTEs
-- Task: for every employee, the total sales as salesperson and the number of direct reports
-- Other table: Sales.Orders

WITH CTE_Total_Sales AS 
(
SELECT 
    e.EmployeeID,
    e.FirstName,
    COALESCE(SUM(o.Sales), 0) AS TotalSales
FROM Sales.Employees AS e 
LEFT JOIN Sales.Orders AS o  
ON e.EmployeeID = o.SalesPersonID
GROUP BY e.EmployeeID, e.FirstName
)
, CTE_Direct_Reports AS
(
SELECT 
    ManagerID,
    COUNT(*) AS DirectReports 
FROM Sales.Employees
GROUP BY ManagerID
)
SELECT 
    cts.EmployeeID,
    cts.FirstName,
    cts.TotalSales,
    COALESCE(cdr.DirectReports , 0) AS DirectReports
FROM CTE_Total_Sales AS cts
LEFT JOIN CTE_Direct_Reports AS cdr  
ON cts.EmployeeID = cdr.ManagerID
ORDER BY cts.EmployeeID ASC;
