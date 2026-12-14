-- Benefit of view

SELECT 
    OrderMonth,
    TotalSales,
    SUM(TotalSales) OVER(ORDER BY OrderMonth) AS RunningTotal
FROM Sales.V_Monthly_Summary;
