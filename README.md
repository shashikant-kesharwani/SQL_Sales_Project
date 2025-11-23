# Retail Sales SQL Project

## Project Overview

This project analyzes retail sales data using SQL. It includes: - Data
Cleaning - Exploratory Data Analysis (EDA) - Sales, Customer & Product
Analysis - Joins, Window Functions, CTEs - Real-world business insights

## Dataset Files

This project contains 4 CSV datasets:

1.  `customers.csv` -- Customer demographic data
2.  `products.csv` -- Product catalog with categories and prices
3.  `orders.csv` -- Customer orders with dates
4.  `sales.csv` -- Line-level item sales with quantities

Total rows: **1000+** across all tables.

## Schema Overview

### Customers Table

  Column        Description
  ------------- --------------------
  customer_id   Unique customer ID
  name          Customer name
  age           Age
  city          City name

### Products Table

  Column         Description
  -------------- ------------------
  product_id     Product ID
  product_name   Name of product
  category       Product category
  price          Product price

### Orders Table

  Column        Description
  ------------- ----------------------
  order_id      Order ID
  customer_id   Customer who ordered
  order_date    Order date

### Sales Table

  Column       Description
  ------------ -------------------
  sale_id      Sale ID
  order_id     Order reference
  product_id   Product reference
  quantity     Quantity sold


## Example SQL Tasks

### 1. Total Revenue

``` sql
SELECT SUM(p.price * s.quantity) AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id;
```

### 2. Top 5 Best-Selling Products

``` sql
SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;
```

### 3. Monthly Sales Trend

``` sql
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(p.price * s.quantity) AS monthly_sales
FROM sales s
JOIN orders o ON s.order_id = o.order_id
JOIN products p ON s.product_id = p.product_id
GROUP BY month
ORDER BY month;
```

