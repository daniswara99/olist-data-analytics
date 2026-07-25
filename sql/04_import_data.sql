-- ==========================
-- Import Customers
-- ==========================
COPY customers
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_customers_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Sellers
-- ==========================
COPY sellers
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_sellers_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Products
-- ==========================
COPY products
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_products_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Orders
-- ==========================
COPY orders
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_orders_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Order Items
-- ==========================
COPY order_items
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_order_items_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Order Payments
-- ==========================
COPY order_payments
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_order_payments_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Order Reviews
-- ==========================
COPY order_reviews
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_order_reviews_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Geolocation
-- ==========================
COPY geolocation
FROM 'D:/PORTO/olist-data-analytics/data/raw/olist_geolocation_dataset.csv'
DELIMITER ','
CSV HEADER;

-- ==========================
-- Import Product Category Translation
-- ==========================
COPY product_category_translation
FROM 'D:/PORTO/olist-data-analytics/data/raw/product_category_name_translation.csv'
DELIMITER ','
CSV HEADER;