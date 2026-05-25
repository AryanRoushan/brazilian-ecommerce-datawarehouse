-- =========================================
-- Analytics Queries
-- =========================================

USE gold_layer;

-- =========================================
-- Total Revenue
-- =========================================

SELECT
    ROUND(SUM(payment_value),2) AS total_revenue
FROM fact_sales;

-- =========================================
-- Total Orders
-- =========================================

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales;

-- =========================================
-- Total Customers
-- =========================================

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM fact_sales;

-- =========================================
-- Average Order Value
-- =========================================

SELECT
    ROUND(AVG(payment_value),2) AS avg_order_value
FROM fact_sales;

-- =========================================
-- Top 10 Product Categories by Revenue
-- =========================================

SELECT
    d.product_category,
    ROUND(SUM(f.payment_value),2) AS revenue

FROM fact_sales f

JOIN dim_products d
ON f.product_id = d.product_id

GROUP BY d.product_category

ORDER BY revenue DESC
LIMIT 10;

-- =========================================
-- Top 10 Sellers by Revenue
-- =========================================

SELECT
    seller_id,
    ROUND(SUM(payment_value),2) AS revenue

FROM fact_sales

GROUP BY seller_id

ORDER BY revenue DESC
LIMIT 10;

-- =========================================
-- Most Used Payment Types
-- =========================================

SELECT
    payment_type,
    COUNT(*) AS total_transactions

FROM fact_sales

GROUP BY payment_type

ORDER BY total_transactions DESC;

-- =========================================
-- Average Review Score
-- =========================================

SELECT
    ROUND(AVG(review_score),2) AS avg_review_score
FROM fact_sales;

-- =========================================
-- Order Status Distribution
-- =========================================

SELECT
    order_status,
    COUNT(*) AS total_orders

FROM fact_sales

GROUP BY order_status

ORDER BY total_orders DESC;

-- =========================================
-- Monthly Revenue Trend
-- =========================================

SELECT
    DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,

    ROUND(SUM(payment_value),2) AS revenue

FROM fact_sales

GROUP BY month

ORDER BY month;

-- =========================================
-- Top States by Customer Count
-- =========================================

SELECT
    customer_state,
    COUNT(*) AS customers

FROM dim_customers

GROUP BY customer_state

ORDER BY customers DESC
LIMIT 10;

-- =========================================
-- Highest Freight Cost Products
-- =========================================

SELECT
    product_id,
    ROUND(AVG(freight_value),2) AS avg_freight

FROM fact_sales

GROUP BY product_id

ORDER BY avg_freight DESC
LIMIT 10;

-- =========================================
-- Payment Installment Analysis
-- =========================================

SELECT
    payment_installments,
    COUNT(*) AS total_orders,
    ROUND(SUM(payment_value),2) AS revenue

FROM fact_sales

GROUP BY payment_installments

ORDER BY payment_installments;

-- =========================================
-- Top Products by Sales Count
-- =========================================

SELECT
    product_id,
    COUNT(*) AS sales_count

FROM fact_sales

GROUP BY product_id

ORDER BY sales_count DESC
LIMIT 10;

-- =========================================
-- Revenue by State
-- =========================================

SELECT
    c.customer_state,
    ROUND(SUM(f.payment_value),2) AS revenue

FROM fact_sales f

JOIN dim_customers c
ON f.customer_id = c.customer_id

GROUP BY c.customer_state

ORDER BY revenue DESC;

-- =========================================
-- Customer Purchase Frequency
-- =========================================

SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders

FROM fact_sales

GROUP BY customer_id

ORDER BY total_orders DESC
LIMIT 10;

-- =========================================
-- Top Reviewed Products
-- =========================================

SELECT
    product_id,
    COUNT(review_score) AS total_reviews,
    ROUND(AVG(review_score),2) AS avg_rating

FROM fact_sales

GROUP BY product_id

ORDER BY total_reviews DESC
LIMIT 10;

-- =========================================
-- Delivered vs Cancelled Orders
-- =========================================

SELECT
    order_status,
    COUNT(*) AS total_orders

FROM fact_sales

WHERE order_status IN ('delivered','canceled')

GROUP BY order_status;

-- =========================================
-- Top Revenue Month
-- =========================================

SELECT
    DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,

    ROUND(SUM(payment_value),2) AS revenue

FROM fact_sales

GROUP BY month

ORDER BY revenue DESC
LIMIT 1;

-- =========================================
-- Lowest Rated Sellers
-- =========================================

SELECT
    seller_id,
    ROUND(AVG(review_score),2) AS avg_rating

FROM fact_sales

GROUP BY seller_id

HAVING COUNT(review_score) > 10

ORDER BY avg_rating ASC
LIMIT 10;