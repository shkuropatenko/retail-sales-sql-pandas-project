# Retail Sales Analysis (SQL + Python)

## Project Overview

This project analyzes retail sales data using Python (Pandas) and SQL (SQLite).  
The goal was to clean raw data, perform exploratory analysis, and identify key business insights related to revenue, profitability, and operational efficiency.

---

## Tech Stack

- Python (Pandas)
- SQL (SQLite)
- VS Code

---

## Dataset

- ~10,000 retail transactions
- Includes: orders, customers, products, sales, profit, discounts, regions, and dates

---

## Data Processing

Performed data cleaning and transformation using Pandas:

- Converted date columns to datetime format
- Created `shipping_days` (delivery duration)
- Created `order_month` for time-based analysis
- Verified no missing values or duplicates

---

## Key SQL Analysis

### 1. Revenue by Region

```sql
SELECT Region, SUM(Sales) AS total_sales
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;
```
