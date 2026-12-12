-- LAG
-- Access a value from previous row within a window
-- LAG(expression, offset, (optional)) OVER(PARTITION BY ProductID ORDER BY OrderDate)
-- Offset default = 1
-- LAG(Sales, 2, 10) OVER(PARTITION BY ProductID ORDER BY OrderDate)

-- Use case 1: Time series analysis
/* Analyze the month-over-month (MoM) performance by finding the percentage change 
in sales between the current month and the previous month */

SELECT 
*,
CurrentMonthSales - PrevMonthSales AS MoM_Change,
ROUND(CAST((CurrentMonthSales - PrevMonthSales) AS FLOAT) / PrevMonthSales * 100 , 1) AS MoM_pct
FROM(
SELECT 
    MONTH(OrderDate) AS OrderMonth,
    SUM(Sales) AS CurrentMonthSales,
    LAG(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate)) AS PrevMonthSales
FROM Sales.Orders
GROUP BY MONTH(OrderDate)
)rb;