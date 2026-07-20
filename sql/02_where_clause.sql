Query 1 — Customers from São Paulo State

How many customers are from São Paulo (SP)?
SELECT *
FROM customers
WHERE customer_state = 'SP';

Query 2 — Count Customers from SP
SELECT COUNT(*) AS total_customers
FROM customers
WHERE customer_state = 'SP';

Query 3 — Customers from São Paulo City
SELECT *
FROM customers
WHERE customer_city = 'sao paulo';

Query 4 — Customers NOT from SP
SELECT *
FROM customers
WHERE customer_state <> 'SP';

Query 5 — Customers from RJ and MG
SELECT *
FROM customers
WHERE customer_state IN ('RJ', 'MG');

Query 6 — Customers NOT from SP, RJ, MG
SELECT *
FROM customers
WHERE customer_state NOT IN ('SP', 'RJ', 'MG');

Query 7 — Customers whose city starts with "sao"
SELECT *
FROM customers
WHERE customer_city LIKE 'sao%';

Query 8 — Customers whose city contains "rio"
SELECT *
FROM customers
WHERE customer_city LIKE '%rio%';

Query 9 — Customers ordered by city
SELECT
customer_city,
customer_state
FROM customers
WHERE customer_state = 'SP'
ORDER BY customer_city;

Query 10 — Find Missing Cities
SELECT *
FROM customers
WHERE customer_city IS NULL;