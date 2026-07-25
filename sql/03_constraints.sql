-- ============================================================
-- OLIST DATABASE
-- 03_constraints.sql
-- Primary Key, Foreign Key, dan Index
-- ============================================================

-- ============================================================
-- DROP FOREIGN KEY (agar script dapat dijalankan berulang)
-- ============================================================

ALTER TABLE orders DROP CONSTRAINT IF EXISTS fk_orders_customer;

ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_order_items_order;
ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_order_items_product;
ALTER TABLE order_items DROP CONSTRAINT IF EXISTS fk_order_items_seller;

ALTER TABLE order_payments DROP CONSTRAINT IF EXISTS fk_order_payments_order;

ALTER TABLE order_reviews DROP CONSTRAINT IF EXISTS fk_order_reviews_order;

-- FK products -> category TIDAK dibuat karena dataset memiliki missing category


-- ============================================================
-- DROP PRIMARY KEY
-- ============================================================

ALTER TABLE customers DROP CONSTRAINT IF EXISTS pk_customers;
ALTER TABLE sellers DROP CONSTRAINT IF EXISTS pk_sellers;
ALTER TABLE products DROP CONSTRAINT IF EXISTS pk_products;
ALTER TABLE orders DROP CONSTRAINT IF EXISTS pk_orders;
ALTER TABLE order_items DROP CONSTRAINT IF EXISTS pk_order_items;
ALTER TABLE order_payments DROP CONSTRAINT IF EXISTS pk_order_payments;
ALTER TABLE product_category_translation DROP CONSTRAINT IF EXISTS pk_product_category_translation;

-- order_reviews tidak memiliki PK
-- geolocation tidak memiliki PK


-- ============================================================
-- DROP INDEX
-- ============================================================

DROP INDEX IF EXISTS idx_orders_purchase_date;
DROP INDEX IF EXISTS idx_orders_status;
DROP INDEX IF EXISTS idx_customers_state;
DROP INDEX IF EXISTS idx_sellers_state;
DROP INDEX IF EXISTS idx_products_category;
DROP INDEX IF EXISTS idx_reviews_score;
DROP INDEX IF EXISTS idx_reviews_review_id;
DROP INDEX IF EXISTS idx_reviews_order_id;


-- ============================================================
-- PRIMARY KEY
-- ============================================================

ALTER TABLE customers
ADD CONSTRAINT pk_customers
PRIMARY KEY (customer_id);


ALTER TABLE sellers
ADD CONSTRAINT pk_sellers
PRIMARY KEY (seller_id);


ALTER TABLE products
ADD CONSTRAINT pk_products
PRIMARY KEY (product_id);


ALTER TABLE orders
ADD CONSTRAINT pk_orders
PRIMARY KEY (order_id);


ALTER TABLE product_category_translation
ADD CONSTRAINT pk_product_category_translation
PRIMARY KEY (product_category_name);


ALTER TABLE order_items
ADD CONSTRAINT pk_order_items
PRIMARY KEY (order_id, order_item_id);


ALTER TABLE order_payments
ADD CONSTRAINT pk_order_payments
PRIMARY KEY (order_id, payment_sequential);



-- ============================================================
-- FOREIGN KEY
-- ============================================================

ALTER TABLE orders
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);


ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);


ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_product
FOREIGN KEY (product_id)
REFERENCES products(product_id);


ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_seller
FOREIGN KEY (seller_id)
REFERENCES sellers(seller_id);


ALTER TABLE order_payments
ADD CONSTRAINT fk_order_payments_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);


ALTER TABLE order_reviews
ADD CONSTRAINT fk_order_reviews_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);



-- ============================================================
-- INDEX
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_orders_purchase_date
ON orders(order_purchase_timestamp);


CREATE INDEX IF NOT EXISTS idx_orders_status
ON orders(order_status);


CREATE INDEX IF NOT EXISTS idx_customers_state
ON customers(customer_state);


CREATE INDEX IF NOT EXISTS idx_sellers_state
ON sellers(seller_state);


CREATE INDEX IF NOT EXISTS idx_products_category
ON products(product_category_name);


CREATE INDEX IF NOT EXISTS idx_reviews_score
ON order_reviews(review_score);


CREATE INDEX IF NOT EXISTS idx_reviews_review_id
ON order_reviews(review_id);


CREATE INDEX IF NOT EXISTS idx_reviews_order_id
ON order_reviews(order_id);