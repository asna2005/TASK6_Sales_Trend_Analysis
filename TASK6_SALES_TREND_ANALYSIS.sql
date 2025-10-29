-- create database
create database sales_data;
use sales_data;

-- create table
CREATE TABLE online_sales (
  TransactionID INT,
  Date DATE,
  ProductCategory VARCHAR(100),
  ProductName VARCHAR(100),
  UnitsSold INT,
  UnitPrice DECIMAL(10,2),
  TotalRevenue DECIMAL(10,2),
  Region VARCHAR(100),
  PaymentMethod VARCHAR(50)
);

-- 1. check data
select*from online_sales;

-- 2.total revenue and number of transactions each month
SELECT 
    YEAR(Date) AS Year,                  -- extract year
    MONTH(Date) AS Month,                -- extract month
    SUM(TotalRevenue) AS Total_Revenue,  -- total revenue per month
    COUNT(TransactionID) AS Total_Orders -- total transactions per month
FROM online_sales
GROUP BY 
    YEAR(Date), MONTH(Date)
ORDER BY 
    Year, Month;
    
-- 3.Show top 3 months with highest total revenue
SELECT 
    YEAR(Date) AS Year,
    MONTH(Date) AS Month,
    SUM(TotalRevenue) AS Total_Revenue
FROM online_sales
GROUP BY 
    YEAR(Date), MONTH(Date)
ORDER BY 
    Total_Revenue DESC
LIMIT 3;

-- 4.Total revenue by each year
SELECT 
    YEAR(Date) AS Year,
    SUM(TotalRevenue) AS Yearly_Revenue,
    COUNT(TransactionID) AS Total_Orders
FROM online_sales
GROUP BY YEAR(Date)
ORDER BY Year;

-- 5. Top performing product categories by revenue
SELECT 
    ProductCategory,
    SUM(TotalRevenue) AS Total_Revenue
FROM online_sales
GROUP BY ProductCategory
ORDER BY Total_Revenue DESC;

-- 6. sales performance by region
SELECT 
    Region,
    SUM(TotalRevenue) AS Total_Revenue,
    COUNT(TransactionID) AS Total_Orders
FROM online_sales
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- 7.Revenue by Product Category (Monthly)
SELECT 
    YEAR(Date) AS Year,
    MONTH(Date) AS Month,
    ProductCategory,
    SUM(TotalRevenue) AS Total_Revenue
FROM online_sales
GROUP BY YEAR(Date), MONTH(Date), ProductCategory
ORDER BY Year, Month, Total_Revenue DESC;

-- 8.Revenue by Payment Method
SELECT 
    PaymentMethod,
    SUM(TotalRevenue) AS Total_Revenue,
    COUNT(TransactionID) AS Total_Transactions
FROM online_sales
GROUP BY PaymentMethod
ORDER BY Total_Revenue DESC;

-- 9.Average Revenue per Transaction
SELECT 
    AVG(TotalRevenue) AS Avg_Revenue_Per_Order
FROM online_sales;

-- 10.Highest Selling Product
SELECT 
    ProductName,
    SUM(TotalRevenue) AS Total_Revenue
FROM online_sales
GROUP BY ProductName
ORDER BY Total_Revenue DESC
LIMIT 1;

-- 11.Quarterly Revenue Trend
SELECT 
    YEAR(Date) AS Year,
    QUARTER(Date) AS Quarter,
    SUM(TotalRevenue) AS Total_Revenue
FROM online_sales
GROUP BY YEAR(Date), QUARTER(Date)
ORDER BY Year, Quarter;

-- 12.Region-wise Monthly Trend
SELECT 
    YEAR(Date) AS Year,
    MONTH(Date) AS Month,
    Region,
    SUM(TotalRevenue) AS Total_Revenue
FROM online_sales
GROUP BY YEAR(Date), MONTH(Date), Region
ORDER BY Year, Month, Total_Revenue DESC;

-- 13.Total Units Sold by Category
SELECT 
    ProductCategory,
    SUM(UnitsSold) AS Total_Units_Sold
FROM online_sales
GROUP BY ProductCategory
ORDER BY Total_Units_Sold DESC;

--  14.Month-over-Month Growth 
SELECT 
    YEAR(Date) AS Year,
    MONTH(Date) AS Month,
    SUM(TotalRevenue) AS Total_Revenue,
    LAG(SUM(TotalRevenue)) OVER (ORDER BY YEAR(Date), MONTH(Date)) AS Prev_Month_Revenue,
    (SUM(TotalRevenue) - LAG(SUM(TotalRevenue)) OVER (ORDER BY YEAR(Date), MONTH(Date))) AS Growth
FROM online_sales
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Year, Month;