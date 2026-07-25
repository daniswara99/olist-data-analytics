-- ==========================================
-- Record Count
-- ==========================================

SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'product_category_translation', COUNT(*) FROM product_category_translation
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
ORDER BY table_name;

-- ==========================================
-- 2. Missing values
-- ==========================================
-- Customers
SELECT COUNT(*) AS missing_customer_id
FROM customers
WHERE customer_id IS NULL;

-- Orders
SELECT COUNT(*) AS missing_order_id
FROM orders
WHERE order_id IS NULL;

-- Reviews
SELECT
COUNT(*) AS missing_category
FROM products
WHERE product_category_name IS NULL
   OR TRIM(product_category_name)='';
SELECT
COUNT(*) AS missing_review_message
FROM order_reviews
WHERE review_comment_message IS NULL;

-- ==========================================
-- 3. Duplicate Check
-- ==========================================
-- Customers
SELECT
customer_id,
COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*)>1;

-- Orders
SELECT
order_id,
COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*)>1;

-- Products
SELECT
product_id,
COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*)>1;

-- Sellers
SELECT
seller_id,
COUNT(*)
FROM sellers
GROUP BY seller_id
HAVING COUNT(*)>1;

--Order Reviews
SELECT
review_id,
order_id,
COUNT(*)
FROM order_reviews
GROUP BY review_id, order_id
HAVING COUNT(*)>1;

-- ==========================================
-- 4. Referential Integrity Check
-- ==========================================
--Order tanpa customer
SELECT COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN customers c
ON o.customer_id=c.customer_id
WHERE c.customer_id IS NULL;

--Order item tanpa product
SELECT COUNT(*) AS orphan_products
FROM order_items oi
LEFT JOIN products p
ON oi.product_id=p.product_id
WHERE p.product_id IS NULL;

--Order item tanpa seller
SELECT COUNT(*) AS orphan_sellers
FROM order_items oi
LEFT JOIN sellers s
ON oi.seller_id=s.seller_id
WHERE s.seller_id IS NULL;

--Payment tanpa order
SELECT COUNT(*) AS orphan_payments
FROM order_payments p
LEFT JOIN orders o
ON p.order_id=o.order_id
WHERE o.order_id IS NULL;

--Review tanpa order
SELECT COUNT(*) AS orphan_reviews
FROM order_reviews r
LEFT JOIN orders o
ON r.order_id=o.order_id
WHERE o.order_id IS NULL;

-- ==========================================
-- 5. Business Rule Validation
-- ==========================================
--Review Score
SELECT *
FROM order_reviews
WHERE review_score NOT BETWEEN 1 AND 5;

--Payment
SELECT *
FROM order_payments
WHERE payment_value < 0;

--Price
SELECT *
FROM order_items
WHERE price <= 0;

-- Freight
SELECT *
FROM order_items
WHERE freight_value < 0;

-- ==========================================
-- 6. Date Validation
-- ==========================================
-- Order approved sebelum purchase
SELECT *
FROM orders
WHERE order_approved_at < order_purchase_timestamp;

--Delivered customer sebelum carrier
SELECT *
FROM orders
WHERE order_delivered_customer_date < order_delivered_carrier_date;

--Estimated delivery lebih awal dari delivery aktual
SELECT *
FROM orders
WHERE order_delivered_customer_date > order_estimated_delivery_date;

-- ==========================================
-- 7. Data Summary
-- ==========================================
SELECT
    (SELECT COUNT(*) FROM customers) AS customers,
    (SELECT COUNT(*) FROM sellers) AS sellers,
    (SELECT COUNT(*) FROM products) AS products,
    (SELECT COUNT(*) FROM orders) AS orders,
    (SELECT COUNT(*) FROM order_items) AS order_items,
    (SELECT COUNT(*) FROM order_payments) AS order_payments,
    (SELECT COUNT(*) FROM order_reviews) AS order_reviews,
    (SELECT COUNT(*) FROM geolocation) AS geolocations,
    (SELECT COUNT(*) FROM product_category_translation) AS product_categories;