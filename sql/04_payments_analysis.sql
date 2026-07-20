Query 1 — Total Marketplace Revenue 
Business Question
How much revenue has the marketplace generated?
SELECT
ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;

Query 2 — Average Payment Value
Business Question
What is the average amount customers pay?
ROUND(AVG(payment_value),2) AS average_payment
FROM payments;


Query 3 — Highest Payment
Business Question
What is the highest payment made?
SELECT
MAX(payment_value) AS highest_payment
FROM payments;

Query 4 — Lowest Payment
SELECT
MIN(payment_value) AS lowest_payment
FROM payments;

Query 5 — Revenue by Payment Type
Business Question
Which payment methods generate the most revenue?
SELECT
payment_type,
ROUND(SUM(payment_value),2) AS revenue
FROM payments
GROUP BY payment_type
ORDER BY revenue DESC;

Query 6 — Number of Payments by Payment Type
Business Question
Which payment method is most popular?
SELECT
payment_type,
COUNT(*) AS total_transactions
FROM payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

Query 7 — Average Payment by Payment Type
SELECT
payment_type,
ROUND(AVG(payment_value),2) AS average_payment
FROM payments
GROUP BY payment_type
ORDER BY average_payment DESC;

Query 8 — Installment Distribution 
Business Question
How many customers use installments?
SELECT
payment_installments,
COUNT(*) AS total_orders
FROM payments
GROUP BY payment_installments
ORDER BY payment_installments;

Query 9 — Highest 10 Payments
Business Question
Which are the top 10 highest-value payments?
SELECT
order_id,
payment_value
FROM payments
ORDER BY payment_value DESC
LIMIT 10;

Query 10 — Payment Type Contribution (%)
Business Question
What percentage of total revenue comes from each payment method?
SELECT
payment_type,
ROUND(
SUM(payment_value) * 100.0 /
(SELECT SUM(payment_value) FROM payments),
2
) AS revenue_percentage
FROM payments
GROUP BY payment_type
ORDER BY revenue_percentage DESC;
