
# 🧩 Task 6 – Sales Trend Analysis Using Aggregations

### 📊 Internship: Data Analyst Internship  
*Tool Used:* MySQL Workbench  
*Dataset:* online_sales  

---

## 🎯 Objective
Analyze monthly revenue and order volume from the online_sales dataset using SQL aggregation techniques.  
The goal is to understand business performance trends by month, year, product category, payment method, and region.

---

## 🧰 Dataset Information
| Column Name | Description |
|--------------|-------------|
| TransactionID | Unique transaction identifier |
| Date | Transaction date |
| ProductCategory | Category of the product sold |
| ProductName | Name of the product |
| UnitsSold | Quantity sold |
| UnitPrice | Price per unit |
| TotalRevenue | Total sale amount (UnitsSold × UnitPrice) |
| Region | Sales region |
| PaymentMethod | Type of payment (Cash, UPI, Credit Card, etc.) |

---

## 🧩 Tasks Performed

### ✅ 1. Monthly Revenue and Order Volume
Grouped data by month and year to find total revenue and number of transactions.

### ✅ 2. Top 3 Months by Revenue
Identified months with the highest sales performance.

### ✅ 3. Yearly Revenue Trend
Calculated total yearly revenue and growth comparison.

### ✅ 4. Product Category Analysis
Analyzed which categories contributed the most revenue.

### ✅ 5. Payment Method Analysis
Compared which payment methods were most frequently used and profitable.

### ✅ 6. Regional Performance
Summarized total revenue and orders per region.

### ✅ 7. Quarterly and Growth Trend (Advanced)
Used window functions to calculate month-over-month growth and quarterly totals.

---

## 💡 Key SQL Functions Used
- *SUM()* → Calculate total revenue  
- *COUNT() / COUNT(DISTINCT)* → Count all or unique records  
- *AVG()* → Find average revenue per order  
- *GROUP BY / ORDER BY* → Group and sort data  
- *LAG()* → Compare previous month’s revenue (advanced trend analysis)  
- *EXTRACT() / YEAR() / MONTH() / QUARTER()* → Extract date parts  

---

## 📈 Insights
- 📆 *March–May* months showed peak sales activity.  
- 💰 *Electronics* and *Clothing* generated the highest revenue.  
- 💳 *UPI* and *Credit Card* were top payment methods.  
- 🌍 *Southern regions* had stronger performance overall.  
- 📈 Overall revenue trend shows consistent year-on-year growth.

---

## 🗂 Files Included
| File Name | Description |
|------------|-------------|
| Task6_Sales_Trend_Analysis.sql | Complete SQL queries for all analysis steps |
| README.md | Project documentation |
| Screenshots/ | MySQL result screenshots (optional) |

---
