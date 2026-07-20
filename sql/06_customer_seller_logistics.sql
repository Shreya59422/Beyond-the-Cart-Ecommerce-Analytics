Query 1 — Top Customer States by Revenue
Business Question
Which customer states generate the highest revenue?
SELECT
    c.customer_state,
    ROUND(SUM(oi.price),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 10;

Query 2 — Top Customer States by Number of Customers
SELECT
customer_state,
COUNT(*) AS customers
FROM customers
GROUP BY customer_state
ORDER BY customers DESC
LIMIT 10;

Query 3 — Highest Spending Customers
SELECT
c.customer_unique_id,
ROUND(SUM(oi.price),2) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

Query 4 — Average Order Value by State
SELECT
c.customer_state,
ROUND(AVG(oi.price),2) AS average_order_value
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY c.customer_state
ORDER BY average_order_value DESC;


Query 5 — Top Sellers by Revenue
SELECT
seller_id,
ROUND(SUM(price),2) AS revenue
FROM order_items
GROUP BY seller_id
ORDER BY revenue DESC
LIMIT 10;

Query 6 — Seller States by Revenue
SELECT
s.seller_state,
ROUND(SUM(oi.price),2) AS revenue
FROM sellers s
JOIN order_items oi
ON s.seller_id=oi.seller_id
GROUP BY s.seller_state
ORDER BY revenue DESC;

Query 7 — Seller States by Number of Sellers
SELECT
seller_state,
COUNT(*) AS sellers
FROM sellers
GROUP BY seller_state
ORDER BY sellers DESC;

Query 8 — Average Revenue per Seller State
SELECT
s.seller_state,
ROUND(SUM(oi.price)/COUNT(DISTINCT s.seller_id),2)
AS revenue_per_seller
FROM sellers s
JOIN order_items oi
ON s.seller_id=oi.seller_id
GROUP BY s.seller_state
ORDER BY revenue_per_seller DESC;

Query 9 — Highest Rated Sellers
SELECT
oi.seller_id,
ROUND(AVG(r.review_score),2) AS average_rating,
COUNT(*) AS reviews
FROM order_items oi
JOIN reviews r
ON oi.order_id=r.order_id
GROUP BY oi.seller_id
HAVING COUNT(*)>=20
ORDER BY average_rating DESC
LIMIT 10;

Query 10 — Average Delivery Time
SELECT
ROUND(
AVG(order_delivered_customer_date-order_purchase_timestamp),
2)
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

Query 11 — Average Delivery Time by State
SELECT
c.customer_state,
ROUND(
AVG(o.order_delivered_customer_date-o.order_purchase_timestamp),
2)
AS average_delivery_days
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days DESC
LIMIT 10;

Query 12 — Delivery Time vs Customer Rating
SELECT
r.review_score,
ROUND(
AVG(o.order_delivered_customer_date-o.order_purchase_timestamp),
2)
AS average_delivery_days
FROM reviews r
JOIN orders o
ON r.order_id=o.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;

Query 13 — Product Categories with Longest Delivery Time
SELECT
ct.product_category_name_english,
ROUND(
AVG(o.order_delivered_customer_date-o.order_purchase_timestamp),
2)
AS average_delivery_days
FROM orders o
JOIN order_items oi
ON o.order_id=oi.order_id
JOIN products p
ON oi.product_id=p.product_id
JOIN category_translation ct
ON p.product_category_name=ct.product_category_name
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY ct.product_category_name_english
ORDER BY average_delivery_days DESC
LIMIT 10;
