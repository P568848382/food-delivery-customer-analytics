# 📊 Executive Summary: Customer Acquisition & Behavioral Analytics

## 🎯 Business Overview
This document summarizes key findings derived from analyzing transactional order data for our food delivery platform. The objective of this study is to evaluate **customer acquisition dynamics, promotional campaign reliance, retention performance, and lifecycle engagement patterns**.

---

## 🔑 Key Insights & Business Findings

### 1. High Organic Acquisition Potential
* **Finding:** **43.90%** of customers acquired in January 2025 placed their first order organically without using any promotional discount.
* **Impact:** Indicates strong baseline product value and brand awareness, reducing the operational need to rely solely on aggressive discount-driven acquisition.

### 2. Promo Sensitivity & Discount Reliance
* **Finding:** Identified a distinct segment of repeat customers (e.g., `DEF9876543210XYZ`, `UVW7890123456JKL`) who order **exclusively** when promo codes are available.
* **Recommendation:** Shift these users from static discounts to dynamic loyalty rewards to protect profit margins without driving immediate churn.

### 3. Early Churn & One-Time Buyers
* **Finding:** **32 users** who were acquired in January 2025 placed only a single order during the month and never returned in subsequent months.
* **Recommendation:** Implement automated push notifications and re-engagement campaigns within **7–14 days** of the initial purchase to improve Day-30 retention rates.

### 4. Lifecycle Trigger Readiness ($N^{\text{th}}$ Order Automation)
* **Finding:** Successfully designed a dynamic SQL trigger logic to isolate users reaching milestone order counts (multiples of 3) on any given target execution date.
* **Application:** Enables Marketing/Growth teams to trigger real-time push notifications or personalized milestone coupons (e.g., *"Congrats on your 3rd order!"*).

---

## 🛠️ Tech Stack & Methodology
* **Database Engine:** PostgreSQL 15+
* **SQL Concepts Applied:** CTEs, Window Functions (`ROW_NUMBER`, `DENSE_RANK`), Conditional Aggregation (`COUNT(CASE WHEN...)`), Date Arithmetic (`INTERVAL`, `DATE_TRUNC`).
