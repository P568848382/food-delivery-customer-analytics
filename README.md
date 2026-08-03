# 🍕 EdTech & Food Delivery Analytics: Customer Acquisition & Retention Insights

[![Database](https://img.shields.io/badge/Database-PostgreSQL%2015%2B-blue.svg)](https://www.postgresql.org/)
[![Focus](https://img.shields.io/badge/Focus-Customer%20Behavior%20%26%20Retention-green.svg)]()
[![SQL Depth](https://img.shields.io/badge/SQL-Advanced%20CTEs%20%26%20Window%20Functions-orange.svg)]()

## 📌 Executive Summary
This project analyzes transactional order data to answer critical business questions regarding **customer acquisition, promo effectiveness, organic adoption, and automated lifecycle marketing**. 

Using PostgreSQL window functions, subqueries, and conditional aggregations, this analysis surfaces actionable insights for marketing, growth, and operations teams.

---

## 🛠️ Data Architecture & Schema

The dataset captures customer orders, restaurant outlets, cuisines, order statuses, and promotional codes.

```sql
CREATE TABLE orders (
    Order_id VARCHAR(20),
    Customer_code VARCHAR(20),
    Placed_at timestamp,
    Restaurant_id VARCHAR(10),
    Cuisine VARCHAR(20),
    Order_status VARCHAR(20),
    Promo_code_Name VARCHAR(20)
);
