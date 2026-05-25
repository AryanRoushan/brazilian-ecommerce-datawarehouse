-- =================================
-- CREATING GOLD LAYER
-- =================================
CREATE DATABASE gold_layer;
USE gold_layer;

-- CREATING CUSTOMER DIMENSION TABLE
CREATE TABLE dim_customers AS
SELECT
 customer_id,
 customer_unique_id,
 customer_zip_code_prefix,
 customer_city,
 customer_state
FROM silver_layer.silver_customers;

SELECT * FROM dim_customers
LIMIT 10;

-- CREATING PRODUCT DIMENSION TABLE
CREATE TABLE dim_products AS 
SELECT
  p.product_id,
  COALESCE(
   t.product_category_name_english,
   p.product_category_name
   ) AS product_category,
   p.product_name_length,
   p.product_description_length,
   p.product_photos_qty,
   p.product_weight_g,
   p.product_length_cm,
   p.product_height_cm,
   p.product_width_cm
FROM silver_layer.silver_products p
LEFT JOIN silver_layer.silver_category_translation t
ON p.product_category_name = t.product_category_name;

SELECT * FROM dim_products;

-- CREATING SELLER DIMENSION TABLE
CREATE TABLE dim_sellers AS 
SELECT
  seller_id,
  seller_zip_code_prefix,
  seller_city,
  seller_state
FROM silver_layer.silver_sellers;

SELECT * FROM dim_sellers
LIMIT 10;

-- CREATING FACT SELLS TABLE
CREATE TABLE fact_sales AS
SELECT
    oi.order_id,
    oi.order_items_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,
    o.order_purchase_timestamp,
    o.order_status,
    oi.price,
    oi.freight_value,
    p.payment_type,
    p.payment_value,
    p.payment_installments,
    r.review_score
FROM silver_layer.silver_order_items oi

LEFT JOIN silver_layer.silver_orders o
ON oi.order_id = o.order_id

LEFT JOIN silver_layer.silver_payments p
ON oi.order_id = p.order_id

LEFT JOIN silver_layer.silver_reviews r
ON oi.order_id = r.order_id;

SELECT * FROM fact_sales
LIMIT 10;

SHOW TABLES;