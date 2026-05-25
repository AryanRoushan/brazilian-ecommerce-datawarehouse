# Data Warehouse Architecture

## Medallion Architecture

This project follows the Medallion Architecture approach:

### Bronze Layer
- Raw CSV data imported directly into MySQL
- Minimal transformation
- Source-level storage

### Silver Layer
- Data cleaning
- Standardization
- Null handling
- Data transformation
- Duplicate removal

### Gold Layer
- Star Schema modeling
- Fact tables
- Dimension tables
- Business-ready analytics

---

# Star Schema

## Fact Table

### fact_sales
Contains:
- order information
- customer information
- seller information
- payment information
- review information

---

## Dimension Tables

### dim_customers
Customer details and locations.

### dim_products
Product details and categories.

### dim_sellers
Seller details and locations.

---

# ETL Flow

CSV Files
↓
Bronze Layer
↓
Silver Layer
↓
Gold Layer
↓
Analytics Queries

---

# Business Analytics

The warehouse supports:
- Revenue analysis
- Seller performance
- Product analysis
- Payment insights
- Customer behavior analysis
- Review analytics