-- ============================================================
-- OLIST E-COMMERCE DATA ANALYTICS PROJECT
-- File        : 07_views.sql
-- Database    : PostgreSQL
-- Description :
-- This script creates analytical views used for reporting
-- and Power BI dashboard development.
-- ============================================================

-- ============================================================
-- Drop Existing Views
-- ============================================================

DROP VIEW IF EXISTS vw_kpi_overview CASCADE;
DROP VIEW IF EXISTS vw_monthly_revenue CASCADE;
DROP VIEW IF EXISTS vw_monthly_orders CASCADE;
DROP VIEW IF EXISTS vw_customer_state CASCADE;
DROP VIEW IF EXISTS vw_top_customers CASCADE;
DROP VIEW IF EXISTS vw_product_category_sales CASCADE;
DROP VIEW IF EXISTS vw_top_sellers CASCADE;
DROP VIEW IF EXISTS vw_review_distribution CASCADE;
DROP VIEW IF EXISTS vw_delivery_performance CASCADE;
DROP VIEW IF EXISTS vw_order_status_summary CASCADE;


-- ============================================================
-- VIEW 1
-- KPI Overview
-- ============================================================

CREATE OR REPLACE VIEW vw_kpi_overview AS

SELECT

    (SELECT ROUND(SUM(payment_value),2)
     FROM order_payments) AS total_revenue,

    (SELECT COUNT(DISTINCT order_id)
     FROM orders) AS total_orders,

    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM customers) AS total_customers,

    (SELECT ROUND(
        SUM(payment_value) /
        COUNT(DISTINCT order_id),2)
     FROM order_payments) AS average_order_value,

    (SELECT ROUND(AVG(review_score),2)
     FROM order_reviews) AS average_review_score;


-- ============================================================
-- VIEW 2
-- Monthly Revenue
-- ============================================================

CREATE OR REPLACE VIEW vw_monthly_revenue AS

SELECT

    DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS revenue

FROM orders o

JOIN order_payments p

ON o.order_id = p.order_id

GROUP BY order_month

ORDER BY order_month;


-- ============================================================
-- VIEW 3
-- Monthly Orders
-- ============================================================

CREATE OR REPLACE VIEW vw_monthly_orders AS

SELECT

    DATE_TRUNC('month', order_purchase_timestamp) AS order_month,

    COUNT(DISTINCT order_id) AS total_orders

FROM orders

GROUP BY order_month

ORDER BY order_month;


-- ============================================================
-- VIEW 4
-- Customer Distribution by State
-- ============================================================

CREATE OR REPLACE VIEW vw_customer_state AS

SELECT

    customer_state,

    COUNT(DISTINCT customer_unique_id) AS total_customers

FROM customers

GROUP BY customer_state

ORDER BY total_customers DESC;


-- ============================================================
-- VIEW 5
-- Top Customers
-- ============================================================

CREATE OR REPLACE VIEW vw_top_customers AS

SELECT

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS total_spending

FROM customers c

JOIN orders o

ON c.customer_id = o.customer_id

JOIN order_payments p

ON o.order_id = p.order_id

GROUP BY c.customer_unique_id;


-- ============================================================
-- VIEW 6
-- Product Category Sales
-- ============================================================

CREATE OR REPLACE VIEW vw_product_category_sales AS

SELECT

    COALESCE(
        t.product_category_name_english,
        'Unknown Category'
    ) AS product_category,

    COUNT(*) AS total_items_sold,

    ROUND(
        SUM(oi.price),
        2
    ) AS total_revenue,

    ROUND(
        AVG(oi.price),
        2
    ) AS average_price

FROM order_items oi

JOIN products p

ON oi.product_id = p.product_id

LEFT JOIN product_category_translation t

ON p.product_category_name =
t.product_category_name

GROUP BY product_category;


-- ============================================================
-- VIEW 7
-- Top Sellers
-- ============================================================

CREATE OR REPLACE VIEW vw_top_sellers AS

SELECT

    seller_id,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        SUM(price),
        2
    ) AS total_revenue,

    ROUND(
        AVG(price),
        2
    ) AS average_order_value

FROM order_items

GROUP BY seller_id;


-- ============================================================
-- VIEW 8
-- Review Distribution
-- ============================================================

CREATE OR REPLACE VIEW vw_review_distribution AS

SELECT

    review_score,

    COUNT(*) AS total_reviews,

    ROUND(

        COUNT(*) * 100.0
        /
        SUM(COUNT(*)) OVER(),

        2

    ) AS percentage

FROM order_reviews

GROUP BY review_score

ORDER BY review_score;


-- ============================================================
-- VIEW 9
-- Delivery Performance
-- ============================================================

CREATE OR REPLACE VIEW vw_delivery_performance AS

SELECT

    CASE

        WHEN order_delivered_customer_date >
             order_estimated_delivery_date

        THEN 'Late Delivery'

        ELSE 'On-Time Delivery'

    END AS delivery_status,

    COUNT(*) AS total_orders,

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

WHERE order_delivered_customer_date IS NOT NULL

GROUP BY delivery_status;


-- ============================================================
-- VIEW 10
-- Order Status Summary
-- ============================================================

CREATE OR REPLACE VIEW vw_order_status_summary AS

SELECT

    o.order_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS total_revenue

FROM orders o

JOIN order_payments p

ON o.order_id = p.order_id

GROUP BY o.order_status;


-- ============================================================
-- VIEW 11
-- Average Delivery Days by State
-- ============================================================

CREATE OR REPLACE VIEW vw_delivery_state AS
SELECT
    c.customer_state,
    ROUND(
        AVG(
            o.order_delivered_customer_date::date -
            o.order_purchase_timestamp::date
        ),
        2
    ) AS average_delivery_days,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days DESC;


-- ============================================================
-- VIEW 12
-- Mothly Delivery
-- ============================================================

CREATE OR REPLACE VIEW vw_monthly_delivery AS
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date AS order_month,

    AVG(
        EXTRACT(
            DAY FROM
            o.order_delivered_customer_date -
            o.order_purchase_timestamp
        )
    ) AS average_delivery_days

FROM orders o
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL

GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)

ORDER BY order_month;


-- ============================================================
-- VIEW 13
-- Mothly Reviews
-- ============================================================

CREATE OR REPLACE VIEW vw_monthly_reviews AS
SELECT
DATE_TRUNC('month', review_creation_date)::date AS review_month,
AVG(review_score) AS average_review_score,
COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY DATE_TRUNC('month', review_creation_date)
ORDER BY review_month;


-- ============================================================
-- VIEW 14
-- Category Reviews
-- ============================================================

CREATE OR REPLACE VIEW vw_category_reviews AS
SELECT
pct.product_category_name_english AS product_category,
AVG(r.review_score) AS average_review_score,
COUNT(*) AS total_reviews
FROM order_reviews r
JOIN orders o
ON r.order_id = o.order_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
ON p.product_category_name = pct.product_category_name
GROUP BY pct.product_category_name_english;


-- ============================================================
-- VIEW 15
-- Average Delivery Days by Category
-- ============================================================
CREATE OR REPLACE VIEW vw_delivery_category AS
SELECT
    pct.product_category_name_english AS product_category,
    ROUND(
        AVG(
            o.order_delivered_customer_date::date
            - o.order_purchase_timestamp::date
        ),2
    ) AS avg_delivery_days
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
JOIN product_category_translation pct
ON p.product_category_name = pct.product_category_name
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY pct.product_category_name_english;


-- ============================================================
-- VIEW 16
--Top 10 Slowest Delivery States
-- ============================================================
CREATE OR REPLACE VIEW vw_delivery_state AS
SELECT
    c.customer_state,
    ROUND(
        AVG(
            o.order_delivered_customer_date::date
            - o.order_purchase_timestamp::date
        ),2
    ) AS avg_delivery_days
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state;

