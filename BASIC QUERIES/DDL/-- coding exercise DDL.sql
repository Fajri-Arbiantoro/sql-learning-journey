-- coding exercise DDL
-- The shipping change: two new delivery columns in orders, then the orders with sales above 10, biggest first.

ALTER TABLE orders
ADD ship_date DATE;
ALTER TABLE orders
ADD ship_status VARCHAR(20);

SELECT 
    order_id,
    order_date,
    sales,
    ship_date,
    ship_status
FROM orders
WHERE sales > 10
ORDER BY sales DESC
    

