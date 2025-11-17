-- ======================================================
-- Project: Retail Sales Analysis
-- Dataset: retail_sales_dataset
-- Objective: analyze sales, product ranking, customer cohorts, and retention
-- ======================================================

-- 1️.Select the database
USE `retail_sales`;

-- ======================================================
-- 2️.Initial Data Exploration (EDA)
-- ======================================================

-- View first 10 rows
SELECT * FROM retail_sales_dataset LIMIT 10;

-- Check unique product categories
SELECT DISTINCT `Product Category` FROM retail_sales_dataset;

-- Check the format of the 'Date' column
SELECT `Date`, COUNT(*) 
FROM retail_sales_dataset
GROUP BY `Date`
ORDER BY `Date`;

-- Basic stats on numeric columns
SELECT 
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    AVG(Age) AS avg_age,
    MIN(`Quantity`) AS min_quantity,
    MAX(`Quantity`) AS max_quantity,
    MIN(`Total Amount`) AS min_total,
    MAX(`Total Amount`) AS max_total
FROM retail_sales_dataset;

-- Count transactions per customer
SELECT `Customer ID`, COUNT(*) AS transactions_count
FROM retail_sales_dataset
GROUP BY `Customer ID`
ORDER BY transactions_count DESC;
-- ======================================================
-- 3️.Data Cleaning / Conversion
-- ======================================================

-- Check if 'Date_Converted' already exists
SHOW COLUMNS FROM retail_sales_dataset;

-- Create Date_Converted column ONLY if it does not exist
ALTER TABLE retail_sales_dataset
ADD COLUMN IF NOT EXISTS Date_Converted DATE;

-- Convert the existing Date_Converted column safely.
-- This avoids MySQL Workbench Safe Update Mode restrictions
UPDATE retail_sales_dataset
SET Date_Converted = STR_TO_DATE(`Date`, '%Y-%m-%d')
WHERE `Date` IS NOT NULL;

SHOW COLUMNS FROM retail_sales_dataset LIKE 'Date_Converted';

UPDATE retail_sales_dataset
SET Date_Converted = STR_TO_DATE(`Date`, '%Y-%m-%d')
WHERE Date_Converted IS NULL;

SELECT Date, Date_Converted
FROM retail_sales_dataset
LIMIT 20;

-- ======================================================
-- 4️.DATA QUALITY CHECKS
-- ======================================================

-- Check for null values
SELECT 
    SUM(`Transaction ID` IS NULL) AS null_transaction_id,
    SUM(Date_Converted IS NULL) AS null_date,
    SUM(`Customer ID` IS NULL) AS null_customer_id,
    SUM(Gender IS NULL) AS null_gender,
    SUM(Age IS NULL) AS null_age,
    SUM(`Product Category` IS NULL) AS null_category,
    SUM(Quantity IS NULL) AS null_quantity,
    SUM(`Price per Unit` IS NULL) AS null_price,
    SUM(`Total Amount` IS NULL) AS null_total_amount
FROM retail_sales_dataset;

-- Check for duplicate transaction IDs
SELECT `Transaction ID`, COUNT(*) AS duplicates
FROM retail_sales_dataset
GROUP BY `Transaction ID`
HAVING duplicates > 1;

-- Detect out-of-range values
SELECT * FROM retail_sales_dataset WHERE Age < 10 OR Age > 100;
SELECT * FROM retail_sales_dataset WHERE Quantity <= 0;
SELECT * FROM retail_sales_dataset WHERE `Price per Unit` <= 0;

-- ======================================================
-- 5️.SALES ANALYSIS
-- ======================================================

-- 5a. Product ranking by revenue
SELECT 
    `Product Category`,
    SUM(Quantity) AS total_units_sold,
    SUM(`Total Amount`) AS total_revenue
FROM retail_sales_dataset
GROUP BY `Product Category`
ORDER BY total_revenue DESC;

-- 5b. Monthly sales trend
SELECT 
    DATE_FORMAT(Date_Converted, '%Y-%m') AS month,
    SUM(`Total Amount`) AS monthly_sales
FROM retail_sales_dataset
GROUP BY month
ORDER BY month;

-- 5c. First purchase and lifetime value per customer
SELECT 
    `Customer ID`,
    MIN(Date_Converted) AS first_purchase,
    COUNT(*) AS total_orders,
    SUM(`Total Amount`) AS total_spent
FROM retail_sales_dataset
GROUP BY `Customer ID`
ORDER BY first_purchase;

-- 5d. Customer retention by year
SELECT
    YEAR(Date_Converted) AS year,
    COUNT(DISTINCT `Customer ID`) AS unique_customers
FROM retail_sales_dataset
GROUP BY year
ORDER BY year;

-- 5e. Purchase ranking per customer (window function)
SELECT
    `Customer ID`,
    Date_Converted,
    `Total Amount`,
    RANK() OVER (PARTITION BY `Customer ID` ORDER BY Date_Converted) AS purchase_rank
FROM retail_sales_dataset
ORDER BY `Customer ID`, purchase_rank;

-- ======================================================
-- END OF SCRIPT
-- ======================================================





