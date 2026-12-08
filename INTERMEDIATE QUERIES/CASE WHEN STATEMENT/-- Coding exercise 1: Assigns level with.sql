-- Coding exercise 1: Assigns level with CASE
-- Loyalty level for every customer: Bronze, Silver, Gold or 'No score'

SELECT 
    CustomerID,
    FirstName,
    Score,
CASE 
    WHEN Score >= 750 THEN 'Gold'
    WHEN Score >= 500 THEN 'Silver'
    WHEN Score < 500 THEN 'Bronze'
    ELSE 'No score'
END AS LoyaltyLevel
FROM Sales.Customers
ORDER BY CustomerID;