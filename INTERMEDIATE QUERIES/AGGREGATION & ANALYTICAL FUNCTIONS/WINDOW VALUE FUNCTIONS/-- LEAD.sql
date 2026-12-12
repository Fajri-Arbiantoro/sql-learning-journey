-- LEAD 
-- Access a value from the next row within a window 
-- LEAD(expression, offset, (optional)) OVER(PARTITION BY ProductID ORDER BY OrderDate)
-- Offset default = 1
-- LEAD(Sales, 2, 10) OVER(PARTITION BY ProductID ORDER BY OrderDate)

/* Analyze the month-over-month (MoM) performance by finding the percentage change 
in sales between the current month and the following month */

SELECT 
*,
FollMonthSales - CurrentMonthSales AS MoM_Change,
ROUND(CAST((CurrentMonthSales - FollMonthSales) AS FLOAT) / FollMonthSales * 100 , 1) AS MoM_pct
FROM(
SELECT 
    MONTH(OrderDate) AS OrderMonth,
    SUM(Sales) AS CurrentMonthSales,
    LEAD(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate)) AS FollMonthSales
FROM Sales.Orders
GROUP BY MONTH(OrderDate)
)rb;