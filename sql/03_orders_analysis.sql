Query 1 – Total Orders
Business Question: How many orders exist in the marketplace?
SELECT COUNT(*) AS total_orders
FROM orders;

Query 2 – Orders by Status 
Business Question: How many orders fall under each order status?
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

Query 3 – Monthly Order Trend 
Business Question: How many orders were placed each month?
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;

Query 4 – Orders by Year
Business Question:How many orders were placed each year?
SELECT
    EXTRACT(YEAR FROM order_purchase_timestamp) AS year,
    COUNT(*) AS total_orders
FROM orders
GROUP BY year
ORDER BY year;

Query 5 – Orders by Month Name
Business Question: Which months have the highest order volume?
SELECT
    TO_CHAR(order_purchase_timestamp, 'Month') AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY total_orders DESC;

Query 6 – Average Delivery Time
Business Question: How many days does delivery take on average?
SELECT
AVG(order_delivered_customer_date - order_purchase_timestamp)
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

Query 7 – Orders with Missing Delivery Date
SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;

Query 8 – Delivered Orders Only
SELECT *
FROM orders
WHERE order_status = 'delivered';

Query 9 – Cancelled Orders
SELECT *
FROM orders
WHERE order_status = 'canceled';

Query 10 – Orders Purchased in 2018
SELECT *
FROM orders
WHERE EXTRACT(YEAR FROM order_purchase_timestamp)=2018;