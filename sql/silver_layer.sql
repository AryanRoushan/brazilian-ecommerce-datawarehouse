-- ====================================
-- SILVER LAYER CREATION
-- ====================================
CREATE DATABASE silver_layer;
USE silver_layer;

-- CREATING CLEANED CUSTOMER TABLE
CREATE TABLE silver_customers AS
SELECT DISTINCT
    customer_id,
    customer_unique_id,
    TRIM(customer_zip_code_prefix) AS customer_zip_code_prefix,
    TRIM(customer_city) AS customer_city,
    TRIM(customer_state) AS customer_state
FROM bronze_layer.bronze_customers
WHERE customer_id IS NOT NULL;

SELECT * FROM silver_customers
LIMIT 10;
SELECT COUNT(*) FROM silver_customers;

-- CREATING CLEANED ORDERS TABLE
CREATE TABLE silver_orders AS
SELECT DISTINCT
    order_id,
    customer_id,
    LOWER(TRIM(order_status)) AS order_status,
    NULLIF(CAST(order_purchase_timestamp AS CHAR), '0000-00-00 00:00:00') AS order_purchase_timestamp,
    NULLIF(CAST(order_approved_at AS CHAR), '0000-00-00 00:00:00') AS order_approved_at,
    NULLIF(CAST(order_delivered_carrier_date AS CHAR), '0000-00-00 00:00:00') AS order_delivered_carrier_date,
    NULLIF(CAST(order_delivered_customer_date AS CHAR), '0000-00-00 00:00:00') AS order_delivered_customer_date,
    NULLIF(CAST(order_estimated_delivery_date AS CHAR), '0000-00-00 00:00:00') AS order_estimated_delivery_date
FROM bronze_layer.bronze_orders
WHERE order_id IS NOT NULL;

SELECT * FROM silver_orders
LIMIT 10;

-- CREATING TABLE SILVER_ORDER_ITEMS 
CREATE TABLE silver_order_items AS
SELECT DISTINCT
    order_id,
    order_items_id,
    product_id,
    seller_id,
    shipping_limit_date,
    ROUND(price,2) AS price,
    ROUND(freight_value,2) AS freight_value
FROM bronze_layer.bronze_order_items
WHERE order_id IS NOT NULL;

-- CREATING TABLE SILVER_PRODUCTS
CREATE TABLE silver_products AS
SELECT DISTINCT
    product_id,
    LOWER(TRIM(product_category_name)) AS product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM bronze_layer.bronze_products
WHERE product_id IS NOT NULL;

SELECT COUNT(*) FROM silver_products;

-- CREATING TABLE SILVER PAYMENTS
CREATE TABLE silver_payments AS
SELECT DISTINCT
    order_id,
    payment_sequential,
    LOWER(TRIM(payment_type)) AS payment_type,
    payment_installments,
    ROUND(payment_value,2) AS payment_value
FROM bronze_layer.bronze_payments
WHERE order_id IS NOT NULL;

SELECT COUNT(*) FROM silver_payments;

-- CREATING TABLE SILVER_SELLERS
CREATE TABLE silver_sellers AS
SELECT DISTINCT
    seller_id,
    seller_zip_code_prefix,
    LOWER(TRIM(seller_city)) AS seller_city,
    UPPER(TRIM(seller_state)) AS seller_state
FROM bronze_layer.bronze_sellers
WHERE seller_id IS NOT NULL;

SELECT COUNT(*) FROM silver_sellers;

-- CREATING TABLE SILVER_REVIEWS
CREATE TABLE silver_reviews AS
SELECT DISTINCT
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    NULLIF(CAST(review_creation_date AS CHAR), '0000-00-00 00:00:00') AS review_creation_date,
    NULLIF(CAST(review_answer_timestamp AS CHAR), '0000-00-00 00:00:00') AS review_answer_timestamp
FROM bronze_layer.bronze_reviews
WHERE review_id IS NOT NULL;

SELECT COUNT(*) FROM silver_reviews;

-- CREATING TABLE SILVER_GEOLOCATION
CREATE TABLE silver_geolocation AS
SELECT DISTINCT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    LOWER(TRIM(geolocation_city)) AS geolocation_city,
    UPPER(TRIM(geolocation_state)) AS geolocation_state
FROM bronze_layer.bronze_geolocation;

SELECT COUNT(*) FROM silver_geolocation;

-- CREATING TABLE SILVER_CATEGORY_TRANSLATION
CREATE TABLE silver_category_translation AS
SELECT DISTINCT
    LOWER(TRIM(product_category_name)) AS product_category_name,
    LOWER(TRIM(product_category_name_english)) AS product_category_name_english
FROM bronze_layer.bronze_category_translation;

SELECT COUNT(*) FROM silver_category_translation;
SELECT * FROM silver_category_translation
LIMIT 10;
SHOW TABLES;