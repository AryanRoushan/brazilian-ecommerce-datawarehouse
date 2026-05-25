# Brazilian E-Commerce Data Warehouse

## Project Overview

This project implements a complete Data Warehouse using Medallion Architecture (Bronze, Silver, Gold layers) in MySQL Workbench using the Brazilian E-Commerce Dataset from Kaggle.

---

## Architecture

### Bronze Layer
Raw CSV data imported into MySQL.

### Silver Layer
Cleaned and transformed data using SQL transformations.

### Gold Layer
Star schema with fact and dimension tables for business analytics.

---

## Technologies Used

- MySQL Workbench
- SQL
- Medallion Architecture
- Star Schema Modeling
- Data Warehousing

---

## Dataset

Brazilian E-Commerce Public Dataset by Olist from Kaggle.

---

## Project Structure

```bash
brazilian-ecommerce-datawarehouse/
│
├── sql/
│   ├── bronze_layer.sql
│   ├── silver_layer.sql
│   ├── gold_layer.sql
│   └── analytics_queries.sql
│
├── screenshots/
│
├── docs/
│
└── README.md
```

---

## Data Warehouse Architecture

### Bronze Layer
- Raw imported CSV files
- Minimal transformations

### Silver Layer
- Data cleaning
- Standardization
- Null handling
- Type corrections

### Gold Layer
- Star Schema
- Fact tables
- Dimension tables
- Business-ready analytics

---

## Fact Table

### fact_sales

Contains:
- Orders
- Products
- Customers
- Sellers
- Payments
- Reviews

---

## Dimension Tables

- dim_customers
- dim_products
- dim_sellers

---

## Business Analytics

This project includes analytics queries for:

- Total Revenue
- Revenue Trends
- Top Sellers
- Product Performance
- Payment Analysis
- Customer Insights
- Review Analysis

---

## Sample KPIs

- Total Revenue
- Average Order Value
- Top Product Categories
- Monthly Revenue Trends
- Seller Performance

---

## Screenshots

### Gold Layer Tables

(Add screenshot here later)

### Fact Sales Preview

(Add screenshot here later)

### Revenue Analytics

(Add screenshot here later)

---

## Future Improvements

- Power BI Dashboard
- Incremental ETL
- Stored Procedures
- Index Optimization
- Cloud Deployment

---

## Author
Aryan Roushan