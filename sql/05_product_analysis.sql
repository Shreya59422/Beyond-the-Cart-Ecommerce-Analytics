Query 1 — Total Products
Business Question
How many products are available in the marketplace?
SELECT COUNT(*) AS total_products
FROM products;

Query 2 — Number of Product Categories
Business Question
How many unique product categories exist?
SELECT COUNT(DISTINCT product_category_name)
AS total_categories
FROM products;

Query 3 — Top 10 Product Categories by Orders 
Business Question
Which product categories sell the most?
SELECT
ct.product_category_name_english,
COUNT(*) AS total_orders
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
JOIN category_translation ct
ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_orders DESC
LIMIT 10;

Query 4 — Top 10 Product Categories by Revenue 
Business Question
Which categories generate the highest revenue?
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
LIMIT 10;

Query 5 — Average Product Price by Category
Business Question
Which product categories have the highest average selling price?
SELECT
ct.product_category_name_english,
ROUND(AVG(oi.price),2) AS average_price
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
JOIN category_translation ct
ON p.product_category_name=ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY average_price DESC
LIMIT 10;

Query 6 — Most Expensive Products Sold
Business Question
Which are the highest-priced products sold?
SELECT
product_id,
price
FROM order_items
ORDER BY price DESC
LIMIT 10;

Query 7 — Product Categories with Highest Freight Cost
Business Question
Which categories have the highest shipping costs?
SELECT
ct.product_category_name_english,
ROUND(AVG(oi.freight_value),2) AS average_freight
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
JOIN category_translation ct
ON p.product_category_name=ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY average_freight DESC
LIMIT 10;

Query 8 — Categories with Highest Average Product Weight
Business Question
Which categories sell the heaviest products?
SELECT
ct.product_category_name_english,
ROUND(AVG(p.product_weight_g),2) AS average_weight
FROM products p
JOIN category_translation ct
ON p.product_category_name=ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY average_weight DESC
LIMIT 10;

Query 9 — Categories with Longest Product Descriptions
Business Question
Which categories have the most detailed product descriptions?
SELECT
ct.product_category_name_english,
ROUND(AVG(p.product_description_lenght),0)
AS avg_description_length
FROM products p
JOIN category_translation ct
ON p.product_category_name=ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY avg_description_length DESC
LIMIT 10;

Query 10 - Executive Query
Business Question
Which product categories generate the highest revenue per order?
SELECT
ct.product_category_name_english,
ROUND(SUM(oi.price),2) AS revenue,
COUNT(*) AS orders,
ROUND(SUM(oi.price)/COUNT(*),2)
AS revenue_per_order
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
JOIN category_translation ct
ON p.product_category_name=ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY revenue_per_order DESC
LIMIT 10;
