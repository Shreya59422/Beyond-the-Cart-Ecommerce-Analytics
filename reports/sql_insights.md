SQL Insights Report 

Module 1
Query 1 – Display All Customer Records
Business Question: What customer information is available in the dataset?
SQL Query:
SELECT *
FROM customers;
Output: Returned all columns and all 99,441 customer records.

Business Insight: The customer dataset contains 99,441 records, with each record storing customer identification and location information such as city, state, and ZIP code prefix.

Business Value: Exploring the complete dataset helps analysts understand the available fields before performing customer segmentation, geographical analysis, and customer behavior studies.

Query 2 – Display Customer City and State
Business Question: Which geographical attributes are available for each customer?

SQL Query
SELECT customer_city,
       customer_state
FROM customers;

Output: Retrieved the city and state information for every customer.

Business Insight:Customer location information enables regional analysis by identifying where customers are concentrated across Brazil.

Business Value: This information supports:
 Regional sales analysis
 Location-based marketing campaigns
 Delivery optimization
 Expansion planning

Query 3 – Display First 20 Customer Records
Business Question: Can we inspect a sample of the dataset before performing analysis?

SQL Query
SELECT *
FROM customers
LIMIT 20;
Output:Displayed the first 20 customer records.

Business Insight:Sampling the dataset confirms that customer information has been imported correctly and provides an overview of the dataset structure.

Business Value: Data exploration is an important preprocessing step that helps identify missing values, formatting issues, and potential inconsistencies before analysis.

Query 4 – Total Customer Records
Business Question: How many customer records exist in the dataset?

SQL Query:
SELECT COUNT(*)
FROM customers;
Output: 99,441

Business Insight: The dataset contains 99,441 customer records, representing customer-order relationships recorded during the analysis period.

Business Value: This metric provides the baseline size of the customer dataset and is useful for validating data completeness and estimating marketplace activity.

Query 5 – Total Unique Customers
Business Question
How many unique customers purchased from the marketplace?

SQL Query
SQL

SELECT COUNT(DISTINCT customer_unique_id)
FROM customers;
Output
96,096

Business Insight
Although there are 99,441 customer records, only 96,096 unique customers exist. This indicates that some customers placed multiple orders.

Approximately 3,345 additional customer records represent repeat purchases.

Business Value
Understanding unique customers is essential for measuring:

Customer acquisition

Customer retention

Repeat purchase rate

Customer Lifetime Value (CLV)

Query 6 – Unique Customer Cities
Business Question
How many different cities does the marketplace serve?

SQL Query
SQL

SELECT COUNT(DISTINCT customer_city)
FROM customers;
Output
4,119 cities

Business Insight
Customers are distributed across 4,119 different cities, demonstrating a broad geographical presence throughout Brazil.

Business Value
This metric helps businesses:

Measure market penetration

Plan logistics operations

Identify underserved regions

Develop regional marketing strategies

Query 7 – Unique Customer States
Business Question
How many Brazilian states are represented in the customer base?

SQL Query
SQL

SELECT COUNT(DISTINCT customer_state)
FROM customers;
Output
27

Business Insight
The marketplace serves customers across all 27 Brazilian states (including the Federal District), indicating nationwide customer coverage.

Business Value
Nationwide presence demonstrates strong market reach and supports strategic decisions related to regional expansion, inventory planning, and distribution networks.

Query 8 – List Customer States Alphabetically
Business Question
Which states does the marketplace operate in?

SQL Query
SQL

SELECT DISTINCT customer_state
FROM customers
ORDER BY customer_state;
Output
Returned all 27 states in alphabetical order.

Business Insight
Customers are present in every Brazilian state, confirming that the marketplace has nationwide customer distribution rather than being concentrated in only a few regions.

Business Value
This serves as the foundation for future state-level analyses, including:

Revenue by state

Customer concentration

Delivery performance

Seller distribution

Regional profitability

📊 Module 1 Summary
Metric	Result
Total Customer Records	99,441
Unique Customers	96,096
Repeat Customer Records	3,345
Unique Cities	4,119
Unique States	27

📌 Key Takeaways
The marketplace contains 99,441 customer records, representing 96,096 unique customers.

Approximately 3.4% of customer records belong to repeat customers, indicating some level of customer retention.

Customers are spread across 4,119 cities and all 27 Brazilian states, demonstrating extensive geographical coverage.

The customer dataset is complete and well-structured, providing a strong foundation for advanced analyses such as customer segmentation, regional revenue analysis, delivery performance, and retention modeling.


Beyond the Cart: Executive Marketplace Analytics
Module Objective
The objective of this module was to learn how to filter records using the WHERE clause. This enables analysts to answer specific business questions rather than analyzing the entire dataset.

Query 1 – Customers from São Paulo State (SP)
Business Question
Retrieve all customers located in São Paulo (SP).

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_state = 'SP';
Output
Returned 41,746 customer records from São Paulo.

Business Insight
São Paulo (SP) has the largest customer base in the marketplace, accounting for a significant share of total customers.

Business Value
This information helps prioritize:

Marketing campaigns

Warehouse placement

Logistics optimization

Regional business investments

Query 2 – Count Customers from SP
Business Question
How many customers are located in São Paulo?

SQL Query
SQL

SELECT COUNT(*) AS total_customers
FROM customers
WHERE customer_state = 'SP';
Output
41,746 customers

Business Insight
Approximately 42% of all customer records belong to São Paulo, making it the marketplace's largest customer market.

Business Value
Knowing the customer concentration supports inventory planning, promotional budgeting, and operational resource allocation.

Query 3 – Customers from São Paulo City
Business Question
Retrieve customers whose city is São Paulo.

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_city = 'sao paulo';
Output
Returned all customers residing in São Paulo city.

Business Insight
São Paulo city alone contributes a substantial portion of customers within São Paulo state, highlighting it as a major urban demand center.

Business Value
Businesses can design city-specific marketing campaigns, improve last-mile delivery, and optimize service availability.

Query 4 – Customers Outside São Paulo
Business Question
Retrieve customers who are not located in São Paulo.

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_state <> 'SP';
Output
Returned customers from the remaining 26 Brazilian states.

Business Insight
Although São Paulo dominates the customer base, the marketplace has customers distributed throughout the rest of Brazil.

Business Value
Understanding customers outside the primary market helps identify expansion opportunities and regional growth potential.

Query 5 – Customers from Rio de Janeiro (RJ) and Minas Gerais (MG)
Business Question
Retrieve customers located in Rio de Janeiro and Minas Gerais.

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_state IN ('RJ', 'MG');
Output
Returned customers belonging to both states.

Business Insight
Rio de Janeiro and Minas Gerais represent two of the marketplace's largest customer markets after São Paulo.

Business Value
Grouping multiple regions allows analysts to compare demand patterns and evaluate regional business performance.

Query 6 – Customers NOT from SP, RJ, and MG
Business Question
Retrieve customers excluding the three largest customer states.

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_state NOT IN ('SP','RJ','MG');
Output
Returned customers from the remaining 24 states.

Business Insight
Even after excluding the three largest states, the marketplace maintains a diverse customer presence across the rest of Brazil.

Business Value
This helps businesses identify emerging markets that may benefit from targeted investments or promotional campaigns.

Query 7 – Cities Starting with "sao"
Business Question
Retrieve customers whose city names begin with "sao".

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_city LIKE 'sao%';
Output
Returned customers from cities such as:

São Paulo

São José dos Campos

São Bernardo do Campo

São José do Rio Preto

and many others.

Business Insight
Many customer records belong to cities beginning with "São," reflecting Brazil's common city naming convention and the concentration of customers in these urban areas.

Business Value
Pattern matching enables analysts to perform flexible searches without knowing the complete city name, making it useful for customer segmentation and data exploration.

Query 8 – Cities Containing "rio"
Business Question
Retrieve customers whose city names contain the word "rio."

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_city LIKE '%rio%';
Output
Returned customers from cities such as:

Rio de Janeiro

Cabo Frio

Rio Grande

São José do Rio Preto

and others.

Business Insight
The LIKE '%rio%' pattern captures multiple cities containing the keyword rather than only exact matches.

Business Value
Wildcard searches improve flexibility when analyzing textual data, especially when city names have multiple variations.

Query 9 – Customers from SP Sorted by City
Business Question
Display customers from São Paulo ordered alphabetically by city.

SQL Query
SQL

SELECT customer_city,
       customer_state
FROM customers
WHERE customer_state = 'SP'
ORDER BY customer_city;
Output
Returned all São Paulo customers sorted alphabetically.

Business Insight
Sorting improves readability and enables quick identification of customer distribution across cities within the state.

Business Value
Ordered results support reporting, operational planning, and customer location analysis.

Query 10 – Missing Customer Cities
Business Question
Are there any customers with missing city information?

SQL Query
SQL

SELECT *
FROM customers
WHERE customer_city IS NULL;
Output
0 rows returned

Business Insight
The customer dataset contains no missing values in the customer_city field, indicating good data quality.

Business Value
High-quality location data ensures accurate geographical analysis and reduces the need for extensive data cleaning before analytics.

📊 Module 2 Summary
Analysis	Result
Customers in SP	41,746
Customers outside SP	57,695
Missing customer cities	0
Filtering techniques learned	WHERE, IN, NOT IN, LIKE, IS NULL, ORDER BY

📌 Key Takeaways
The WHERE clause allows analysts to focus on specific subsets of data instead of analyzing the complete dataset.

São Paulo (SP) is the marketplace's dominant customer region, with 41,746 customer records.

Pattern matching using LIKE enables flexible text searches, making it easier to analyze city-based customer distributions.

The dataset contains no missing customer city values, confirming strong data quality for geographical analysis.

Combining filtering with sorting (ORDER BY) produces cleaner, more interpretable reports.



SQL Insights Report – Module 3
Beyond the Cart: Executive Marketplace Analytics
Module Objective
The objective of this module was to analyze the marketplace's order data to understand purchasing trends, order lifecycle, delivery performance, and operational efficiency.

Query 1 – Total Orders
Business Question
How many orders were placed on the marketplace?

SQL
SQL

SELECT COUNT(*) AS total_orders
FROM orders;
Output
99,441 Orders

Business Insight
The marketplace processed 99,441 customer orders, providing a large transaction base for operational and customer behavior analysis.

Business Value
Understanding total order volume is the foundation for measuring business growth, forecasting demand, and evaluating operational performance.

Query 2 – Order Status Distribution
Business Question
How are orders distributed across different statuses?

SQL
SQL

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
Output
Status	Orders
Delivered	96,478
Shipped	1,107
Canceled	625
Unavailable	609
Invoiced	314
Processing	301
Created	5
Approved	2

Business Insight
97% of orders were successfully delivered.

Only 625 orders were canceled.

Very few orders remain in intermediate processing stages.

Business Value
A high delivery success rate indicates strong operational performance and efficient fulfillment processes.

Query 3 – Monthly Order Trend
Business Question
How did order volume change over time?

SQL
SQL

SELECT
DATE_TRUNC('month', order_purchase_timestamp) AS month,
COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;
Output Highlights
Dataset begins in September 2016

Rapid growth throughout 2017

Peak order activity during 2018

Business Insight
The marketplace experienced steady growth over time, with customer demand increasing significantly after 2016.

Business Value
Monthly trend analysis helps businesses forecast demand, manage inventory, and allocate operational resources.

Query 4 – Orders by Year
Business Question
How many orders were placed each year?

SQL
SQL

SELECT
EXTRACT(YEAR FROM order_purchase_timestamp) AS year,
COUNT(*) AS total_orders
FROM orders
GROUP BY year
ORDER BY year;
Output
Year	Orders
2016	329
2017	45,101
2018	54,011

Business Insight
Order volume increased dramatically from 329 orders in 2016 to over 54,000 orders in 2018, demonstrating rapid marketplace expansion.

Business Value
Year-over-year growth analysis helps evaluate business scalability and long-term performance.

Query 5 – Orders by Month Name
Business Question
Which months experience the highest purchasing activity?

Output
Month	Orders
August	10,843
May	10,573
July	10,318
March	9,893
June	9,412

Business Insight
August recorded the highest order volume, followed closely by May and July, indicating seasonal peaks in customer purchasing behavior.

Business Value
Businesses can prepare inventory, staffing, and promotional campaigns around historically high-demand months.

Query 6 – Average Delivery Time
Business Question
How long does delivery take on average?

Output
12 Days 13 Hours

(≈ 12.56 days)

Business Insight
Customers typically receive their orders within approximately 12.5 days.

Business Value
Average delivery time serves as a key logistics performance indicator and directly influences customer satisfaction.

Query 7 – Orders Without Delivery Date
Business Question
How many orders do not have a recorded delivery date?

SQL
SQL

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;
Output
2,965 Orders

Business Insight
These orders are primarily associated with canceled, unavailable, or still-processing orders.

Business Value
Tracking undelivered orders helps identify operational bottlenecks and improve fulfillment efficiency.

Query 8 – Delivered Orders
Business Question
Retrieve all successfully delivered orders.

Output
96,478 records

Business Insight
Delivered orders represent the marketplace's completed transactions and form the basis for revenue, delivery, and customer satisfaction analyses.

Business Value
These records are essential for evaluating business performance and calculating key operational metrics.

Query 9 – Cancelled Orders
Business Question
Retrieve all canceled orders.

Output
625 records

Business Insight
Canceled orders account for less than 1% of total transactions, reflecting a low cancellation rate.

Business Value
Analyzing cancellation patterns can reveal issues related to inventory shortages, payment failures, or customer dissatisfaction.

Query 10 – Orders Purchased in 2018
Business Question
Retrieve all orders placed during 2018.

Output
Returned all orders from the year 2018.

Business Insight
2018 represents the marketplace's strongest year within the dataset, accounting for the majority of recorded orders.

Business Value
Analyzing a single year enables detailed performance evaluation and year-specific business reporting.

📊 Module 3 Summary
Metric	Value
Total Orders	99,441
Delivered Orders	96,478
Cancelled Orders	625
Average Delivery Time	12.56 Days
Orders Without Delivery Date	2,965
Peak Order Month	August (10,843 Orders)
Highest Order Year	2018 (54,011 Orders)

📌 Key Takeaways
The marketplace processed 99,441 orders, indicating a substantial transaction volume.

A 97% delivery success rate reflects strong operational efficiency and reliable order fulfillment.

Order volume grew significantly from 329 orders in 2016 to over 54,000 orders in 2018, highlighting rapid business expansion.

August was the busiest month, suggesting seasonal demand patterns that can guide inventory and marketing strategies.

The average delivery time of approximately 12.5 days provides a benchmark for evaluating logistics performance.

Only 625 orders were canceled, indicating a relatively low cancellation rate and stable customer purchasing behavior.

🎯 Interview Answer (Module 3)
"In Module 3, I analyzed the marketplace's order data using PostgreSQL. I used aggregate functions, GROUP BY, DATE_TRUNC, and EXTRACT to study order trends, delivery performance, and operational efficiency. I found that the marketplace processed 99,441 orders with a 97% delivery success rate, experienced strong growth from 2016 to 2018, and had an average delivery time of about 12.5 days. These analyses demonstrate how SQL can be used to monitor business performance and support operational decision-making."

SQL Insights Report – Module 4
Beyond the Cart: Executive Marketplace Analytics
Module Objective
The objective of this module was to analyze payment transactions to understand marketplace revenue, customer payment behavior, preferred payment methods, and installment usage.

Query 1 – Total Marketplace Revenue
Business Question
How much revenue has the marketplace generated?

SQL
SQL

SELECT ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;
Output
$16,008,872.12

Business Insight
The marketplace generated over $16 million in total revenue during the recorded period.

Business Value
Total revenue is the most important financial KPI and serves as the foundation for business performance analysis, budgeting, and forecasting.

Query 2 – Average Payment Value
Business Question
What is the average payment amount?

SQL
SQL

SELECT ROUND(AVG(payment_value),2)
FROM payments;
Output
$154.10

Business Insight
Customers spend an average of $154.10 per payment transaction, indicating the marketplace primarily serves mid-priced purchases.

Business Value
Average payment value helps estimate customer purchasing behavior and supports pricing and promotional strategies.

Query 3 – Highest Payment
Business Question
What is the highest recorded payment?

SQL
SQL

SELECT MAX(payment_value)
FROM payments;
Output
$13,664.08

Business Insight
The highest single payment exceeded $13K, showing that the marketplace also processes premium or bulk purchases.

Business Value
Identifying high-value transactions helps detect VIP customers, enterprise purchases, or unusual payment activity.

Query 4 – Lowest Payment
Business Question
What is the smallest payment?

SQL
SQL

SELECT MIN(payment_value)
FROM payments;
Output
$0.00

Business Insight
A few transactions have zero payment value, likely due to vouchers, promotional credits, or special order adjustments.

Business Value
Zero-value transactions should be reviewed to understand promotional campaigns or payment processing anomalies.

Query 5 – Revenue by Payment Type
Business Question
Which payment methods generate the most revenue?

Output
Payment Type	Revenue
Credit Card	$12.54M
Boleto	$2.87M
Voucher	$379.44K
Debit Card	$217.99K
Not Defined	$0

Business Insight
Credit cards contribute the overwhelming majority of marketplace revenue, while boleto serves as the second-largest payment method.

Business Value
Understanding revenue by payment type helps optimize payment partnerships, transaction fees, and checkout experience.

Query 6 – Number of Transactions by Payment Type
Business Question
Which payment method is used most frequently?

Output
Payment Type	Transactions
Credit Card	76,795
Boleto	19,784
Voucher	5,775
Debit Card	1,529
Not Defined	3

Business Insight
Credit cards are by far the preferred payment method, accounting for most customer transactions.

Business Value
This insight helps prioritize payment gateway optimization and improve the user experience for the most commonly used payment methods.

Query 7 – Average Payment by Payment Type
Business Question
Which payment method has the highest average transaction value?

Output
Payment Type	Average Payment
Credit Card	$163.32
Boleto	$145.03
Debit Card	$142.57
Voucher	$65.70
Not Defined	$0

Business Insight
Customers paying by credit card tend to make higher-value purchases compared to other payment methods.

Business Value
This information helps businesses tailor financing offers, loyalty programs, and promotional campaigns.

Query 8 – Installment Distribution
Business Question
How do customers use installment payments?

Output (Top Values)
Installments	Orders
1	52,546
2	12,413
3	10,461
4	7,098
5	5,239

Business Insight
Most customers prefer to pay in a single installment, while installment usage gradually declines as the number of installments increases.

Business Value
Installment analysis helps financial teams design flexible payment options while managing credit risk.

Query 9 – Top 10 Highest Payments
Business Question
Which orders generated the highest payment values?

Output
Highest payment:

$13,664.08

Top 10 payments range between approximately $4.7K and $13.7K.

Business Insight
A small number of premium transactions contribute significantly to marketplace revenue.

Business Value
These high-value orders are useful for VIP customer analysis, fraud monitoring, and premium customer segmentation.

Query 10 – Revenue Contribution by Payment Type
Business Question
What percentage of revenue comes from each payment method?

Output
Payment Type	Revenue %
Credit Card	78.34%
Boleto	17.92%
Voucher	2.37%
Debit Card	1.36%
Not Defined	0%

Business Insight
Nearly four out of every five revenue dollars come from credit card transactions, making it the dominant payment channel.

Business Value
Revenue concentration highlights the importance of maintaining a reliable credit card payment infrastructure while identifying opportunities to strengthen alternative payment methods.

📊 Module 4 Summary
Metric	Value
Total Revenue	$16,008,872.12
Average Payment	$154.10
Highest Payment	$13,664.08
Lowest Payment	$0.00
Most Used Payment Method	Credit Card
Largest Revenue Source	Credit Card (78.34%)
Most Common Installment	1 Installment (52,546 Orders)

📌 Key Takeaways
The marketplace generated over $16 million in revenue during the recorded period.

Credit cards dominate both transaction volume and revenue, accounting for 78.34% of total revenue and 76,795 transactions.

The average payment value is $154.10, indicating that most purchases fall within a mid-range price segment.

The largest single payment was $13,664.08, demonstrating the presence of high-value transactions alongside regular consumer purchases.

Most customers prefer single-installment payments, while installment usage decreases steadily as installment counts increase.

A few zero-value payments exist and may represent vouchers, promotional credits, or special transaction cases that warrant further review.

🎯 Interview Answer
"In Module 4, I analyzed payment transactions using PostgreSQL to evaluate the marketplace's financial performance. I calculated total revenue, average payment value, revenue by payment method, installment distribution, and payment contribution percentages. My analysis showed that the marketplace generated over $16 million in revenue, with credit cards contributing more than 78% of total revenue. I also observed that most customers preferred single-installment payments, providing valuable insights into customer payment behavior and revenue distribution."


SQL Insights Report – Module 5
Beyond the Cart: Product & Category Analysis
Module Objective
Analyze products and categories to identify top-selling products, highest revenue-generating categories, premium product segments, shipping costs, and product characteristics.

Query 1 – Total Products
Business Question
How many products are available in the marketplace?

SQL
SQL

SELECT COUNT(*) AS total_products
FROM products;
Output
32,951 Products

Business Insight
The marketplace contains 32,951 unique products, offering customers a wide variety of choices.

Business Value
A large product catalog increases customer options but also requires efficient inventory and category management.

Query 2 – Total Product Categories
Business Question
How many product categories exist?

SQL
SQL

SELECT COUNT(DISTINCT product_category_name)
FROM products;
Output
73 Categories

Business Insight
Products are organized into 73 different categories, enabling broad product diversification.

Business Value
Category-level analysis helps identify strong-performing and underperforming product segments.

Query 3 – Top 10 Categories by Orders
Business Question
Which categories receive the highest number of orders?

Output
Category	Orders
bed_bath_table	11,115
health_beauty	9,670
sports_leisure	8,641
furniture_decor	8,334
computers_accessories	7,827
housewares	6,964
watches_gifts	5,991
telephony	4,545
garden_tools	4,347
auto	4,235

Business Insight
The Bed, Bath & Table category receives the highest order volume, making it the marketplace's most frequently purchased category.

Business Value
High-order categories require strong inventory planning and supplier coordination to avoid stock shortages.

Query 4 – Top Categories by Revenue
Business Question
Which product categories generate the highest revenue?

Output
Category	Revenue
health_beauty	$1.26M
watches_gifts	$1.21M
bed_bath_table	$1.04M
sports_leisure	$988K
computers_accessories	$912K
furniture_decor	$730K
cool_stuff	$635K
housewares	$632K
auto	$593K
garden_tools	$485K

Business Insight
Although Bed, Bath & Table has the highest number of orders, Health & Beauty generates the highest revenue, indicating higher average selling prices.

Business Value
Revenue analysis identifies the categories contributing most to business profitability.

Query 5 – Highest Average Product Price
Business Question
Which categories sell the most expensive products?

Output
Category	Average Price
computers	$1,098.34
small_appliances_home_oven_and_coffee	$624.29
home_appliances_2	$476.12
agro_industry_and_commerce	$342.12
musical_instruments	$281.62
small_appliances	$280.78
fixed_telephony	$225.69
construction_tools_safety	$208.99
watches_gifts	$201.14
air_conditioning	$185.27

Business Insight
Computer products command the highest average selling price, making them premium products within the marketplace.

Business Value
Premium categories often generate higher profit margins despite lower sales volume.

Query 6 – Most Expensive Products Sold
Business Question
Which individual products have the highest selling price?

Output
Highest Product Price:

$6,735.00

Top ten products range between $3,999 and $6,735.

Business Insight
The marketplace contains several premium products priced above $4,000, targeting high-value customers.

Business Value
Monitoring expensive products supports fraud detection, insurance planning, and premium customer segmentation.

Query 7 – Categories with Highest Freight Cost
Business Question
Which product categories have the highest shipping costs?

Output
Category	Avg Freight
computers	$48.45
home_appliances_2	$44.54
furniture_mattress_and_upholstery	$42.91
kitchen_dining_laundry_garden_furniture	$42.70
furniture_bedroom	$42.50
office_furniture	$40.55

Business Insight
Large appliances and furniture incur the highest delivery costs due to their size and weight.

Business Value
Shipping cost analysis supports logistics optimization and pricing strategies.

Query 8 – Heaviest Product Categories
Business Question
Which categories contain the heaviest products?

Output
Category	Average Weight (g)
furniture_mattress_and_upholstery	13,190 g
office_furniture	12,741 g
kitchen_dining_laundry_garden_furniture	11,599 g
furniture_bedroom	9,997 g
home_appliances_2	9,913 g

Business Insight
Furniture-related categories contain the heaviest products, directly influencing shipping costs and delivery times.

Business Value
Weight analysis helps optimize warehouse operations and shipping logistics.

Query 9 – Longest Product Descriptions
Business Question
Which categories have the most detailed product descriptions?

Output
Category	Avg Description Length
computers	2,129
office_furniture	1,353
books_technical	1,352
health_beauty	1,137
food	1,137

Business Insight
Computer products have the longest descriptions, reflecting the need to communicate technical specifications and detailed product information.

Business Value
Detailed descriptions improve customer understanding, reduce purchase uncertainty, and can lower return rates.

Query 10 – Revenue per Order
Business Question
Which categories generate the highest revenue per order?

Output
Category	Revenue per Order
computers	$1,098.34
small_appliances_home_oven_and_coffee	$624.29
home_appliances_2	$476.12
agro_industry_and_commerce	$342.12
musical_instruments	$281.62

Business Insight
The Computers category generates the highest revenue per order, indicating customers make fewer but significantly higher-value purchases.

Business Value
Revenue per order helps identify premium categories that contribute strongly to revenue even with lower order volumes.

📊 Module 5 Summary
KPI	Result
Total Products	32,951
Product Categories	73
Highest Order Category	Bed Bath Table
Highest Revenue Category	Health Beauty
Most Expensive Category	Computers
Highest Product Price	$6,735
Highest Freight Category	Computers
Heaviest Category	Furniture Mattress & Upholstery
Most Detailed Descriptions	Computers
Highest Revenue per Order	Computers

📌 Key Takeaways
The marketplace offers 32,951 products across 73 categories, reflecting a broad and diversified catalog.

Bed Bath Table leads in order volume, while Health Beauty generates the highest overall revenue, showing that popularity and revenue leadership can differ.

Computers stand out as the premium category, with the highest average selling price, highest revenue per order, longest product descriptions, and highest average freight cost.

Furniture-related categories contain the heaviest products, which contributes to increased shipping costs and operational complexity.

Premium product categories generate substantial revenue despite relatively lower order volumes, highlighting opportunities for high-margin sales strategies.

🎯 Interview Answer
"In Module 5, I used SQL JOINs to combine product, order item, and category translation tables. I analyzed product performance by identifying the highest-selling categories, highest revenue-generating categories, premium product segments, shipping costs, product weights, and revenue per order. One key insight was that while Bed Bath Table had the highest number of orders, Health Beauty generated the most revenue. Additionally, the Computers category had the highest average selling price and revenue per order, making it the marketplace's premium segment."


📄 SQL Insights Report – Module 6
Beyond the Cart: Customer, Seller & Logistics Intelligence
Module Objective
Analyze customer behavior, seller performance, and logistics efficiency to understand marketplace growth, customer value, seller contribution, and operational performance.

👥 Section A – Customer Intelligence
Query 1 – Top Customer States by Revenue
Business Question
Which customer states generate the highest marketplace revenue?

Output
State	Revenue
SP	$5.20M
RJ	$1.82M
MG	$1.59M
RS	$750K
PR	$683K
SC	$521K
BA	$511K
DF	$303K
GO	$295K
ES	$275K

Business Insight
São Paulo (SP) is the marketplace's largest revenue contributor, generating more than $5.2 million, significantly outperforming all other states.

Business Value
Revenue by state helps prioritize marketing investments, logistics infrastructure, and regional expansion strategies.

Query 2 – Top Customer States by Customer Count
Output
State	Customers
SP	41,746
RJ	12,852
MG	11,635
RS	5,466
PR	5,045
SC	3,637
BA	3,380
DF	2,140
ES	2,033
GO	2,020

Business Insight
Customer distribution closely mirrors revenue distribution, with São Paulo accounting for the largest customer base.

Business Value
Understanding customer concentration helps optimize regional marketing campaigns and customer acquisition strategies.

Query 3 – Highest Spending Customers
Output
Top Customer Spend:

$13,440

Top 10 customers spent between $4,590 and $13,440.

Business Insight
A small group of customers contributes significantly higher revenue, highlighting the presence of high-value customers.

Business Value
These customers are ideal candidates for loyalty programs, premium memberships, and personalized marketing.

Query 4 – Average Order Value by State
Output
Top States

State	Average Order Value
PB	$191.48
AL	$180.89
AC	$173.73
RO	$165.97
PA	$165.69
AP	$164.32
PI	$160.36
TO	$157.53
RN	$156.97
CE	$153.76

Business Insight
Although São Paulo generates the highest revenue overall, smaller states such as Paraíba (PB) have the highest average order values.

Business Value
Average Order Value (AOV) helps identify premium regional markets where customers spend more per purchase.

🏪 Section B – Seller Intelligence
Query 5 – Top Sellers by Revenue
Output
Highest Seller Revenue

$229,473

Top sellers generated between $135K and $229K.

Business Insight
A relatively small number of sellers contribute a significant share of marketplace revenue.

Business Value
High-performing sellers should be retained through strategic partnerships and incentive programs.

Query 6 – Seller Revenue by State
Output
State	Revenue
SP	$8.75M
PR	$1.26M
MG	$1.01M
RJ	$844K
SC	$632K
RS	$379K

Business Insight
Seller revenue is highly concentrated in São Paulo, reinforcing its importance as the marketplace's commercial hub.

Business Value
Regional seller performance helps guide recruitment and expansion of seller networks.

Query 7 – Number of Sellers by State
Output
State	Sellers
SP	1,849
PR	349
MG	244
SC	190
RJ	171

Business Insight
São Paulo has the largest seller ecosystem, explaining its dominant revenue contribution.

Business Value
A larger seller base increases product diversity and marketplace competitiveness.

Query 8 – Revenue per Seller by State
Output
State	Revenue/Seller
MA	$36,409
BA	$15,030
PE	$10,166
RJ	$4,936
SP	$4,734

Business Insight
Although São Paulo has the largest number of sellers, Maranhão (MA) generates the highest revenue per seller, indicating greater seller productivity.

Business Value
Revenue per seller measures marketplace efficiency and identifies regions with highly productive sellers.

Query 9 – Highest Rated Sellers
Output
Top Seller Rating:

⭐ 5.00

(All listed sellers have 20 or more reviews, ensuring reliable rankings.)

Business Insight
Several sellers consistently maintain ratings above 4.8, demonstrating exceptional customer satisfaction.

Business Value
Highly rated sellers should receive increased visibility, promotional opportunities, and preferred marketplace status.

Query 10 – Average Delivery Time
Result
12.56 Days

Business Insight
The marketplace delivers orders in approximately 12.5 days on average, establishing a benchmark for delivery performance.

Business Value
Average delivery time serves as a key logistics KPI for monitoring operational efficiency.

Query 11 – States with Longest Delivery Time
Results
State	Avg Delivery
RR	29.39 Days
AP	27.19 Days
AM	26.43 Days
AL	24.54 Days
PA	23.77 Days

Business Insight
Northern and remote states experience significantly longer delivery times due to geographical challenges and transportation limitations.

Business Value
Identifies regions where logistics improvements and warehouse expansion can reduce delivery delays.

Query 12 – Delivery Time vs Review Score
Results
Rating	Avg Delivery
⭐1	21.31 Days
⭐2	16.66 Days
⭐3	14.26 Days
⭐4	12.31 Days
⭐5	10.69 Days

Business Insight
There is a strong negative relationship between delivery time and customer satisfaction. Customers receiving faster deliveries consistently provide higher ratings.

Business Value
Reducing delivery times can directly improve customer satisfaction, reviews, and repeat purchases.

Query 13 – Product Categories with Longest Delivery Time
Top Categories
Category	Avg Delivery
Office Furniture	20.84 Days
Christmas Supplies	15.74 Days
Fashion Shoes	15.44 Days
Security & Services	15.14 Days
Home Comfort 2	14.57 Days

Business Insight
Bulky and seasonal products require considerably longer delivery times than average products.

Business Value
These categories may benefit from optimized inventory placement, regional warehouses, or specialized logistics partnerships.

Bonus Query – Late Deliveries
Result
7,827 Late Deliveries

Business Insight
A substantial number of orders exceeded their estimated delivery dates, indicating opportunities to improve logistics reliability.

Business Value
Reducing late deliveries can enhance customer trust, improve review scores, and decrease customer service complaints.




Module 7 – Executive Business Intelligence
Module Objective
Use advanced SQL techniques to generate executive-level business insights by identifying high-value customers, top-performing product categories, revenue trends, seller rankings, and regional business performance.

Query 1 – Top 10 Customers by Lifetime Spending
Business Question
Who are the marketplace's most valuable customers?

Output
Customer	Lifetime Spending ($)
Customer 1	13,664.08
Customer 2	9,553.02
Customer 3	7,571.63
Customer 4	7,274.88
Customer 5	6,929.31
Customer 6	6,922.21
Customer 7	6,726.66
Customer 8	6,081.54
Customer 9	4,809.44
Customer 10	4,764.34

Business Insight
A small group of customers contributes exceptionally high lifetime revenue, with the top customer spending $13,664. These customers represent the marketplace's most valuable segment.

Business Value
These customers should be targeted through premium loyalty programs, personalized offers, and exclusive benefits to maximize retention and long-term revenue.

Query 2 – Top Product Categories by Revenue
Business Question
Which product categories contribute the most revenue?

Output
Category	Revenue ($)
Health & Beauty	1.26M
Watches & Gifts	1.21M
Bed & Bath Table	1.04M
Sports & Leisure	988K
Computers & Accessories	912K
Furniture Decor	730K
Cool Stuff	635K
Housewares	632K
Auto	593K
Garden Tools	485K

Business Insight
Health & Beauty and Watches & Gifts are the marketplace's strongest revenue drivers, each generating over $1 million.

Business Value
These categories should receive higher inventory allocation, marketing budgets, and promotional focus to sustain revenue growth.

Query 3 – Monthly Revenue Trend
Business Question
How has revenue changed over time?

Key Findings
Revenue started at $252 in September 2016 during the marketplace's launch period.

Throughout 2017, monthly revenue increased steadily as customer adoption grew.

The business reached over $1 million in monthly revenue during 2018, demonstrating strong marketplace expansion.

Business Insight
The marketplace experienced consistent month-over-month growth, indicating successful customer acquisition and increasing transaction volume.

Business Value
Revenue trend analysis enables executives to evaluate business growth, identify seasonality, and support future sales forecasting.

Query 4 – Seller Ranking by Revenue
Business Question
Which sellers contribute the highest revenue?

Output
Rank	Seller Revenue ($)
1	229,473
2	222,776
3	200,473
4	194,042
5	187,924
6	176,432
7	160,237
8	141,746
9	138,969
10	135,172

Business Insight
The top-ranked sellers contribute a significant share of marketplace revenue, highlighting their strategic importance.

Business Value
Recognizing high-performing sellers helps the business design incentive programs, strengthen partnerships, and improve seller retention.

Query 5 – Best Performing States
Business Question
Which states generate the strongest marketplace performance?

Output
State	Orders	Customers	Revenue ($)
SP	41,745	40,301	5.99M
RJ	12,852	12,384	2.14M
MG	11,635	11,259	1.87M
RS	5,466	5,277	891K
PR	5,045	4,882	811K

Business Insight
São Paulo dominates every major marketplace KPI, including customer count, order volume, and total revenue, making it the company's most valuable regional market.

Business Value
Regional performance analysis helps prioritize investments, optimize logistics, and allocate marketing resources to maximize business growth.

📊 Module 7 Summary
KPI	Result
Highest Customer Lifetime Value	$13,664
Top Revenue Category	Health & Beauty
Revenue Trend	Consistent Growth (2016–2018)
Highest Seller Revenue	$229K
Best Performing State	São Paulo (SP)

🎯 Key Business Conclusions
A small number of high-value customers generate substantial lifetime revenue, making customer retention a critical business strategy.

Health & Beauty and Watches & Gifts are the leading revenue-generating categories and should remain strategic priorities.

Monthly revenue demonstrates steady growth, reflecting successful marketplace expansion and increasing customer engagement.

Revenue is concentrated among a limited number of top-performing sellers, emphasizing the need for strong seller relationship management.

São Paulo is the marketplace's dominant region across revenue, orders, and customer base, making it the highest-priority market for future investments.
