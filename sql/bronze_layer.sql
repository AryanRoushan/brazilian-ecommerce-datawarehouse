-- ====================================
-- CREATING BRONZE LAYER
-- ====================================
CREATE DATABASE bronze_layer;

USE bronze_layer;
-- CREATING BRONZE CUSTOMER TABLE
CREATE TABLE bronze_customers (
customer_id VARCHAR(50),
customer_unique_id VARCHAR(50),
customer_zip_code_prefix INT,
customer_city VARCHAR(100),
customer_state VARCHAR(10)
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_customers_dataset.csv'
INTO TABLE bronze_customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- CREATING BRONZE ORDER TABLE

CREATE TABLE bronze_orders (
order_id VARCHAR(50),
customer_id VARCHAR(50),
order_status VARCHAR(50),
order_purchase_timestamp DATETIME,
order_approved_at DATETIME,
order_delivered_carrier_date DATETIME,
order_delivered_customer_date DATETIME,
order_estimated_delivery_date DATETIME
);
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
LOAD DATA LOCAL INFILE 'path to csv file/olist_orders_dataset.csv'
INTO TABLE bronze_orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- CREATING BRONZE ORDER ITEM TABLE

CREATE TABLE  bronze_order_items (
order_id VARCHAR(50),
order_items_id INT,
product_id VARCHAR(50),
seller_id VARCHAR(50),
shipping_limit_date DATETIME,
price DECIMAL(10,2),
freight_value DECIMAL(10,2)
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_order_items_dataset.csv'
INTO TABLE bronze_order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM bronze_order_items;

-- CREATING BRONZE PRODUCTS TABLE

CREATE TABLE bronze_products (
product_id VARCHAR(50),
product_category_name VARCHAR(255),
product_name_length INT,
product_description_length INT,
product_photos_qty INT,
product_weight_g INT,
product_length_cm INT,
product_height_cm INT,
product_width_cm INT
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_products_dataset.csv'
INTO TABLE bronze_products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM bronze_products;

-- BRONZE_PAYMENT_TABLE
CREATE TABLE bronze_payments (
order_id VARCHAR(50),
payment_sequential INT,
payment_type VARCHAR(50),
payment_installments INT,
payment_value DECIMAL(10,2)
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_order_payments_dataset.csv'
INTO TABLE bronze_payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
select count(*) from bronze_payments;

-- BRONZE_SELLERS TABLE CREATION
CREATE TABLE bronze_sellers (
seller_id VARCHAR(50),
seller_zip_code_prefix INT,
seller_city VARCHAR(100),
seller_state VARCHAR (10)
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_sellers_dataset.csv'
INTO TABLE bronze_sellers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
select count(*) from bronze_sellers;

-- BRONZE_REVIEWS TABLE CREATION
CREATE TABLE bronze_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_order_reviews_dataset.csv'
INTO TABLE bronze_reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM bronze_reviews;

-- BRONZE_GEOLOCATION TABLE CREATION
CREATE TABLE bronze_geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,7),
    geolocation_lng DECIMAL(10,7),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);
LOAD DATA LOCAL INFILE 'path to csv file/olist_geolocation_dataset.csv'
INTO TABLE bronze_geolocation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM bronze_geolocation;

-- BRONZE_CATEGORY_TRANSLATION TABLE CREATION
CREATE TABLE bronze_category_translation (
    product_category_name VARCHAR(255),
    product_category_name_english VARCHAR(255)
);
LOAD DATA LOCAL INFILE 'path to csv file/product_category_name_translation.csv'
INTO TABLE bronze_category_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM bronze_category_translation;
SHOW TABLES;

SELECT COUNT(*) FROM bronze_customers;
SELECT COUNT(*) FROM bronze_orders;
SELECT COUNT(*) FROM bronze_order_items;
SELECT COUNT(*) FROM bronze_products;
SELECT COUNT(*) FROM bronze_payments;
SELECT COUNT(*) FROM bronze_sellers;
SELECT COUNT(*) FROM bronze_reviews;
SELECT COUNT(*) FROM bronze_geolocation;
SELECT COUNT(*) FROM bronze_category_translation;
