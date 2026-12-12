-- Coding Exercise 2: Walk a hierarchy with recursive CTE
-- Task: the managers above Carol (EmployeeID 5), step by step up to the top

-- Anchor Query
WITH CTE_Approval_Steps AS
(
SELECT 
    EmployeeID,
    FirstName,
    Department,
    ManagerID,
    1 AS ApprovalStep
FROM Sales.Employees 
WHERE EmployeeID = (SELECT ManagerID FROM Sales.Employees WHERE EmployeeID = 5)
    UNION ALL
SELECT 
    e.EmployeeID,
    e.FirstName,
    e.Department,
    e.ManagerID,
    ApprovalStep + 1
FROM Sales.Employees AS e
INNER JOIN CTE_Approval_Steps AS cas
ON e.EmployeeID = cas.ManagerID
)
SELECT 
    ApprovalStep,
    EmployeeID,
    FirstName,
    Department
FROM CTE_Approval_Steps
ORDER BY ApprovalStep ASC;