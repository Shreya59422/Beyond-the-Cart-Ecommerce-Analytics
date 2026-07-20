--MOdule-07
--Query 1 – Top 10 Customers by Lifetime Spending (Customer Segmentation)
--Business Question
--Who are our highest-value customers?
SELECT
c.customer_unique_id,
ROUND(SUM(p.payment_value),2) AS lifetime_value
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_unique_id
ORDER BY lifetime_value DESC
LIMIT 10;

--Query 2 – Top 10 Product Categories by Revenue Contribution (Pareto Analysis)
--Business Question
--Which product categories generate the highest revenue?
SELECT
ct.product_category_name_english,
ROUND(SUM(oi.price),2) AS revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
JOIN category_translation ct
ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY revenue DESC
LIMIT 10

--Query 3 – Monthly Revenue Trend (CTE)
--Business Question
--How has revenue changed over time?
WITH monthly_sales AS
(
SELECT
DATE_TRUNC('month',o.order_purchase_timestamp) AS month,
SUM(p.payment_value) AS revenue
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY DATE_TRUNC('month',o.order_purchase_timestamp)
)
SELECT
month,
ROUND(revenue,2) AS revenue
FROM monthly_sales
ORDER BY month

--Query 4 – Top 10 Sellers by Revenue (Window Function)
--Business Question
--Rank sellers according to revenue.
SELECT
seller_id,
revenue,
RANK() OVER(ORDER BY revenue DESC) AS seller_rank
FROM
(
SELECT
seller_id,
SUM(price) AS revenue
FROM order_items
GROUP BY seller_id
)t
LIMIT 10;

--Query 5 – Best Performing States (Revenue + Orders + Customers)
--Business Question
--Which states are the strongest business markets?
SELECT
c.customer_state,
COUNT(DISTINCT o.order_id) AS total_orders,
COUNT(DISTINCT c.customer_unique_id) AS customers,
ROUND(SUM(p.payment_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC;
