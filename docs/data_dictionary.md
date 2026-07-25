# Data Dictionary

Dataset: Olist Brazilian E-Commerce Public Dataset

## customers

| Column | Data Type | Description |
|---------|-----------|-------------|
| customer_id | VARCHAR | Unique customer identifier |
| customer_unique_id | VARCHAR | Unique identifier for the same customer |
| customer_zip_code_prefix | INTEGER | Customer ZIP code prefix |
| customer_city | VARCHAR | Customer city |
| customer_state | VARCHAR | Customer state |

---

## orders

| Column | Data Type | Description |
|---------|-----------|-------------|
| order_id | VARCHAR | Unique order identifier |
| customer_id | VARCHAR | Customer identifier |
| order_status | VARCHAR | Order status |
| order_purchase_timestamp | TIMESTAMP | Purchase date and time |
| order_approved_at | TIMESTAMP | Payment approval timestamp |
| order_delivered_carrier_date | TIMESTAMP | Date shipped by carrier |
| order_delivered_customer_date | TIMESTAMP | Date delivered to customer |
| order_estimated_delivery_date | TIMESTAMP | Estimated delivery date |

---

## order_items

| Column | Data Type | Description |
|---------|-----------|-------------|
| order_id | VARCHAR | Order identifier |
| order_item_id | INTEGER | Item sequence in order |
| product_id | VARCHAR | Product identifier |
| seller_id | VARCHAR | Seller identifier |
| shipping_limit_date | TIMESTAMP | Shipping deadline |
| price | DECIMAL | Product price |
| freight_value | DECIMAL | Shipping cost |

---

## order_payments

| Column | Data Type | Description |
|---------|-----------|-------------|
| order_id | VARCHAR | Order identifier |
| payment_sequential | INTEGER | Payment sequence |
| payment_type | VARCHAR | Payment method |
| payment_installments | INTEGER | Number of installments |
| payment_value | DECIMAL | Payment amount |

---

## order_reviews

| Column | Data Type | Description |
|---------|-----------|-------------|
| review_id | VARCHAR | Review identifier |
| order_id | VARCHAR | Order identifier |
| review_score | INTEGER | Customer rating (1–5) |
| review_comment_title | TEXT | Review title |
| review_comment_message | TEXT | Review message |
| review_creation_date | TIMESTAMP | Review creation date |
| review_answer_timestamp | TIMESTAMP | Seller response timestamp |

---

## products

| Column | Data Type | Description |
|---------|-----------|-------------|
| product_id | VARCHAR | Product identifier |
| product_category_name | VARCHAR | Product category |
| product_name_length | INTEGER | Product name length |
| product_description_length | INTEGER | Product description length |
| product_photos_qty | INTEGER | Number of product photos |
| product_weight_g | DECIMAL | Product weight (grams) |
| product_length_cm | DECIMAL | Product length (cm) |
| product_height_cm | DECIMAL | Product height (cm) |
| product_width_cm | DECIMAL | Product width (cm) |

---

## sellers

| Column | Data Type | Description |
|---------|-----------|-------------|
| seller_id | VARCHAR | Seller identifier |
| seller_zip_code_prefix | INTEGER | Seller ZIP code prefix |
| seller_city | VARCHAR | Seller city |
| seller_state | VARCHAR | Seller state |

---

## product_category_translation

| Column | Data Type | Description |
|---------|-----------|-------------|
| product_category_name | VARCHAR | Portuguese category name |
| product_category_name_english | VARCHAR | English category name |

---

## geolocation

| Column | Data Type | Description |
|---------|-----------|-------------|
| geolocation_zip_code_prefix | INTEGER | ZIP code prefix |
| geolocation_lat | DECIMAL | Latitude |
| geolocation_lng | DECIMAL | Longitude |
| geolocation_city | VARCHAR | City |
| geolocation_state | VARCHAR | State |