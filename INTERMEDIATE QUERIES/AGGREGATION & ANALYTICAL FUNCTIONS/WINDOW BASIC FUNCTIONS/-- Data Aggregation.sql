-- Data Aggregation

-- Find total number of orders, total sales, average sales, highest sales, and lowest sales

SELECT 
    customerid,
    COUNT(*) AS total_nr_orders,
    SUM(sales) AS total_sales,
    AVG(sales) AS AVG_sales,
    MAX(sales) AS highest_sales,
    MIN(sales) AS lowest_sales
FROM sales.orders
GROUP BY customerid;

