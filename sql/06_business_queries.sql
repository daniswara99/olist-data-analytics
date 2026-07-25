-- ============================================================
-- OLIST E-COMMERCE DATA ANALYTICS PROJECT
-- File        : 06_business_queries.sql
-- Section     : KPI Overview
-- Database    : PostgreSQL
-- Dataset     : Olist Brazilian E-Commerce
--
-- Description:
-- This section contains the core business KPIs used to
-- evaluate overall marketplace performance.
-- ============================================================

-- ============================================================
-- Q01. Total Revenue
-- ============================================================
-- Business Question:
-- How much total revenue has the marketplace generated?
--
-- Business Value:
-- Measures the total amount of money received from all
-- completed customer payments.
-- ============================================================
SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM order_payments;


-- ============================================================
-- Q02. Total Orders
-- ============================================================
-- Business Question:
-- How many orders have been placed by customers?
--
-- Business Value:
-- Indicates marketplace transaction volume.
-- ============================================================
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- ============================================================
-- Q03. Total Customers
-- ============================================================
-- Business Question:
-- How many unique customers have made purchases?
--
-- Business Value:
-- Represents the size of the customer base.
-- ============================================================
SELECT
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers;


-- ============================================================
-- Q04. Average Order Value (AOV)
-- ============================================================
-- Business Question:
-- What is the average revenue generated per order?
--
-- Business Value:
-- A higher AOV indicates customers spend more money
-- in each transaction.
-- ============================================================
SELECT
    ROUND(
        SUM(payment_value)
        /
        COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM order_payments;


-- ============================================================
-- Q05. Average Review Score
-- ============================================================
-- Business Question:
-- What is the average customer review score?
--
-- Business Value:
-- Measures overall customer satisfaction.
-- ============================================================
SELECT
    ROUND(
        AVG(review_score),
        2
    ) AS average_review_score
FROM order_reviews;


-- ============================================================
-- SECTION 2. SALES ANALYSIS
-- ============================================================

-- ============================================================
-- Q06. Revenue by Year
-- ============================================================
-- Business Question:
-- How has the marketplace revenue changed each year?
--
-- Business Value:
-- Helps identify annual business growth trends and
-- overall marketplace performance.
-- ============================================================
SELECT
    EXTRACT(YEAR FROM o.order_purchase_timestamp) AS order_year,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY order_year
ORDER BY order_year;


-- ============================================================
-- Q07. Revenue by Month
-- ============================================================
-- Business Question:
-- How does monthly revenue fluctuate over time?
--
-- Business Value:
-- Identifies seasonality and monthly sales trends.
-- ============================================================
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
    ROUND(SUM(p.payment_value), 2) AS monthly_revenue
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY order_month
ORDER BY order_month;


-- ============================================================
-- Q08. Monthly Order Trend
-- ============================================================
-- Business Question:
-- How many orders are placed each month?
--
-- Business Value:
-- Measures customer purchasing activity over time.
-- ============================================================
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY order_month;


-- ============================================================
-- Q09. Monthly Revenue Growth Rate
-- ============================================================
-- Business Question:
-- What is the month-over-month revenue growth rate?
--
-- Business Value:
-- Measures business growth and detects periods of
-- increasing or declining sales.
-- ============================================================
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
        SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN order_payments p
        ON o.order_id = p.order_id
    GROUP BY order_month
)
SELECT
    order_month,

    ROUND(revenue,2) AS revenue,

    ROUND(
        LAG(revenue) OVER(ORDER BY order_month),
        2
    ) AS previous_month_revenue,

    ROUND(
        (
            (revenue - LAG(revenue) OVER(ORDER BY order_month))
            /
            LAG(revenue) OVER(ORDER BY order_month)
        ) * 100,
        2
    ) AS growth_percentage
FROM monthly_revenue
ORDER BY order_month;


-- ============================================================
-- Q10. Revenue by Order Status
-- ============================================================
-- Business Question:
-- Which order status contributes the most revenue?
--
-- Business Value:
-- Evaluates how order fulfillment status impacts
-- marketplace revenue.
-- ============================================================
SELECT

    o.order_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS total_revenue,

    ROUND(
        AVG(p.payment_value),
        2
    ) AS average_payment

FROM orders o

JOIN order_payments p
    ON o.order_id = p.order_id

GROUP BY o.order_status

ORDER BY total_revenue DESC;


-- ============================================================
-- SECTION 3. CUSTOMER ANALYSIS
-- ============================================================

-- ============================================================
-- Q11. Customer Distribution by State
-- ============================================================
-- Business Question:
-- Which states have the highest number of customers?
--
-- Business Value:
-- Helps identify the largest customer markets and supports
-- regional marketing strategies.
-- ============================================================
SELECT
    customer_state,

    COUNT(DISTINCT customer_unique_id) AS total_customers

FROM customers

GROUP BY customer_state

ORDER BY total_customers DESC;


-- ============================================================
-- Q12. Top 10 Customers by Total Spending
-- ============================================================
-- Business Question:
-- Who are the top 10 customers based on total spending?
--
-- Business Value:
-- Identifies high-value customers for loyalty programs
-- and personalized marketing campaigns.
-- ============================================================
SELECT

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(p.payment_value),2) AS total_spending,

    ROUND(AVG(p.payment_value),2) AS average_order_value

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

JOIN order_payments p
ON o.order_id = p.order_id

GROUP BY c.customer_unique_id

ORDER BY total_spending DESC

LIMIT 10;


-- ============================================================
-- Q13. Repeat Customers
-- ============================================================
-- Business Question:
-- Which customers have made more than one purchase?
--
-- Business Value:
-- Measures customer loyalty and identifies repeat buyers.
-- ============================================================
SELECT

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS total_orders

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_unique_id

HAVING COUNT(DISTINCT o.order_id) > 1

ORDER BY total_orders DESC;



-- ============================================================
-- Q14. Top 10 Cities by Number of Customers
-- ============================================================
-- Business Question:
-- Which cities contribute the largest customer base?
--
-- Business Value:
-- Supports geographic expansion and targeted marketing.
-- ============================================================
SELECT
    customer_city,

    customer_state,

    COUNT(DISTINCT customer_unique_id) AS total_customers

FROM customers

GROUP BY

    customer_city,
    customer_state

ORDER BY total_customers DESC

LIMIT 10;


-- ============================================================
-- Q15. Customer Segmentation Based on Total Spending
-- ============================================================
-- Business Question:
-- How can customers be segmented based on their total
-- spending?
--
-- Business Value:
-- Helps identify High, Medium, and Low Value Customers
-- for customer relationship management.
-- ============================================================
WITH customer_spending AS (
    SELECT

        c.customer_unique_id,

        ROUND(SUM(p.payment_value),2) AS total_spending

    FROM customers c

    JOIN orders o
        ON c.customer_id = o.customer_id

    JOIN order_payments p
        ON o.order_id = p.order_id

    GROUP BY c.customer_unique_id
)

SELECT
    customer_unique_id,

    total_spending,

    CASE

        WHEN total_spending >= 1000 THEN 'High Value'

        WHEN total_spending >= 500 THEN 'Medium Value'

        ELSE 'Low Value'

    END AS customer_segment

FROM customer_spending

ORDER BY total_spending DESC;


-- ============================================================
-- SECTION 4. PRODUCT ANALYSIS
-- ============================================================

-- ============================================================
-- Q16. Top 10 Product Categories by Number of Orders
-- ============================================================
-- Business Question:
-- Which product categories receive the highest number
-- of customer orders?
--
-- Business Value:
-- Identifies the most popular product categories based
-- on transaction volume.
-- ============================================================
SELECT

    COALESCE(t.product_category_name_english, 'Unknown Category')
        AS product_category,

    COUNT(DISTINCT oi.order_id) AS total_orders

FROM order_items oi

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

GROUP BY product_category

ORDER BY total_orders DESC

LIMIT 10;


-- ============================================================
-- Q17. Revenue by Product Category
-- ============================================================
-- Business Question:
-- Which product categories generate the highest revenue?
--
-- Business Value:
-- Identifies the most profitable product categories.
-- ============================================================
SELECT

    COALESCE(t.product_category_name_english, 'Unknown Category')
        AS product_category,

    ROUND(SUM(oi.price),2) AS total_revenue

FROM order_items oi

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

GROUP BY product_category

ORDER BY total_revenue DESC;


-- ============================================================
-- Q18. Average Product Price by Category
-- ============================================================
-- Business Question:
-- Which product categories have the highest average price?
--
-- Business Value:
-- Helps identify premium-priced product categories.
-- ============================================================
SELECT

    COALESCE(t.product_category_name_english, 'Unknown Category')
        AS product_category,

    ROUND(AVG(oi.price),2) AS average_price,

    COUNT(*) AS total_items_sold

FROM order_items oi

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

GROUP BY product_category

HAVING COUNT(*) >= 30

ORDER BY average_price DESC;


-- ============================================================
-- Q19. Top 10 Best-Selling Products
-- ============================================================
-- Business Question:
-- Which individual products are sold most frequently?
--
-- Business Value:
-- Identifies the marketplace's best-selling products.
-- ============================================================
SELECT

    oi.product_id,

    COALESCE(t.product_category_name_english, 'Unknown Category')
        AS product_category,

    COUNT(*) AS total_items_sold,

    ROUND(SUM(oi.price),2) AS total_revenue

FROM order_items oi

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name

GROUP BY

    oi.product_id,
    product_category

ORDER BY total_items_sold DESC

LIMIT 10;


-- ============================================================
-- Q20. Product Category Revenue Contribution
-- ============================================================
-- Business Question:
-- What percentage of total revenue does each product
-- category contribute?
--
-- Business Value:
-- Measures each category's contribution to overall
-- marketplace revenue and supports strategic decisions.
-- ============================================================
WITH category_revenue AS (

    SELECT

        COALESCE(
            t.product_category_name_english,
            'Unknown Category'
        ) AS product_category,

        SUM(oi.price) AS revenue

    FROM order_items oi

    JOIN products p
        ON oi.product_id = p.product_id

    LEFT JOIN product_category_translation t
        ON p.product_category_name = t.product_category_name

    GROUP BY product_category

)

SELECT

    product_category,

    ROUND(revenue,2) AS total_revenue,

    ROUND(
        revenue /
        SUM(revenue) OVER() * 100,
        2
    ) AS revenue_percentage

FROM category_revenue

ORDER BY total_revenue DESC;


-- ============================================================
-- SECTION 5. SELLER, REVIEW & LOGISTICS ANALYSIS
-- ============================================================

-- ============================================================
-- Q21. Top 10 Sellers by Revenue
-- ============================================================
-- Business Question:
-- Which sellers generate the highest revenue?
--
-- Business Value:
-- Identifies top-performing sellers that contribute the
-- most to marketplace revenue.
-- ============================================================
SELECT

    oi.seller_id,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    ROUND(SUM(oi.price),2) AS total_revenue,

    ROUND(AVG(oi.price),2) AS average_order_value

FROM order_items oi

GROUP BY oi.seller_id

ORDER BY total_revenue DESC

LIMIT 10;


-- ============================================================
-- Q22. Review Score Distribution
-- ============================================================
-- Business Question:
-- How are customer review scores distributed?
--
-- Business Value:
-- Provides an overview of customer satisfaction levels.
-- ============================================================
SELECT

    review_score,

    COUNT(*) AS total_reviews,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        2
    ) AS percentage

FROM order_reviews

GROUP BY review_score

ORDER BY review_score;


-- ============================================================
-- Q23. Late Delivery Performance
-- ============================================================
-- Business Question:
-- What percentage of delivered orders arrived late?
--
-- Business Value:
-- Measures logistics performance by comparing the
-- actual delivery date with the estimated delivery date.
-- ============================================================
SELECT

    CASE

        WHEN order_delivered_customer_date >
             order_estimated_delivery_date

        THEN 'Late Delivery'

        ELSE 'On-Time Delivery'

    END AS delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        2
    ) AS percentage

FROM orders

WHERE order_delivered_customer_date IS NOT NULL

GROUP BY delivery_status

ORDER BY total_orders DESC;


-- ============================================================
-- Q24. Average Delivery Time
-- ============================================================
-- Business Question:
-- What is the average delivery time from purchase
-- until customer delivery?
--
-- Business Value:
-- Measures the overall efficiency of the logistics process.
-- ============================================================
SELECT

    ROUND(

        AVG(

            EXTRACT(

                DAY FROM

                order_delivered_customer_date
                -
                order_purchase_timestamp

            )

        ),

        2

    ) AS average_delivery_days

FROM orders

WHERE order_delivered_customer_date IS NOT NULL;


-- ============================================================
-- Q25. Impact of Delivery Performance on Review Score
-- ============================================================
-- Business Question:
-- Does late delivery affect customer satisfaction?
--
-- Business Value:
-- Evaluates the relationship between delivery
-- performance and customer review scores.
-- ============================================================
SELECT

    CASE

        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date

        THEN 'Late Delivery'

        ELSE 'On-Time Delivery'

    END AS delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(r.review_score),
        2
    ) AS average_review_score

FROM orders o

JOIN order_reviews r

ON o.order_id = r.order_id

WHERE o.order_delivered_customer_date IS NOT NULL

GROUP BY delivery_status

ORDER BY average_review_score DESC;