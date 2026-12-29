
-- CREATE DATABASE RETAIL CHAIN PROFIT LEAKAGE

CREATE DATABASE Retail_Chain_Profit_Leakage


-- SWITCH TO THE DATABASE

USE Retail_Chain_Profit_Leakage

/* CREATE SCHEMA TABLES SUCH AS Sales_Transactions, Product_Master, Inventory_Daily,
Returns, Vendor_Supply, Promotions, Customer_Master Imported Successfully */

-- 1. CREATE SALES TRANSACTIONS TABLE

CREATE TABLE Sales_Transactions
(
Order_ID VARCHAR(20),
Order_Date DATETIME2,
Store_ID VARCHAR(20),
Customer_ID VARCHAR(20),
SKU_ID VARCHAR(20),
Quantity INT,
Selling_Price DECIMAL(12,2),
Discount_Amount DECIMAL(12,2),
Promo_ID VARCHAR(20),
Delivery_Type VARCHAR(30),
Payment_Mode VARCHAR(30),
Order_Status VARCHAR(30),
SKU_Mapping_Status VARCHAR(30),
Promo_Mapping_Status VARCHAR(30),
Promo_Status VARCHAR(50),
Selling_Price_Status VARCHAR(30),
Discount_Amount_Status VARCHAR(30),
Order_Date_Status VARCHAR(30),
Promo_Recovery_Status VARCHAR(50)
)


--2.  CREATE PRODUCT MASTER TABLE

CREATE TABLE Product_Master
(
SKU_ID VARCHAR(20),
SKU_Name VARCHAR(150),
Category VARCHAR(100),
Sub_Category VARCHAR(100),
Brand VARCHAR(100),
Tax_Percent DECIMAL(5,2),
Unit_Cost DECIMAL(12,2),
MRP DECIMAL(12,2)
)


-- 3. CREATE INVENTORY DAILY TABLE

CREATE TABLE Inventory_Daily
(
Date DATE,
Store_ID VARCHAR(20),
SKU_ID VARCHAR(20),
Reorder_Level INT,
Opening_Stock INT,
Closing_Stock INT,
Warehouse_Stock INT
)


-- CHANGE INVENTORY DATE COLUMN TO DATETIME2

ALTER TABLE Inventory_Daily
ALTER COLUMN Date DATETIME2


-- 4. CREATE RETURNS TABLE

CREATE TABLE Returns
(
Return_ID VARCHAR(20),
Order_ID VARCHAR(20),
SKU_ID VARCHAR(20),
Order_Date DATETIME2,
Return_Date DATETIME2,
Return_Reason VARCHAR(100),
Refund_Amount DECIMAL(12,2),
Return_Status VARCHAR(30),
Sales_Mapping_Status VARCHAR(30),
Return_ID_Status VARCHAR(30),
Return_Analysis_Status VARCHAR(50),
Retun_Date_Status VARCHAR(30),
Return_Reason_Status VARCHAR(30),
Return_Details_Status VARCHAR(50),
Sales_Order_Date_Available VARCHAR(30),
Return_Date_Recovery_Status VARCHAR(50),
SKU_Mapping_Status VARCHAR(30),
Order_Mapping_Status VARCHAR(30)
)


-- 5. CREATE VENDOR SUPPLY TABLE

CREATE TABLE Vendor_Supply
(
PO_ID VARCHAR(20),
Vendor_ID VARCHAR(20),
SKU_ID VARCHAR(20),
Store_ID VARCHAR(20),
PO_Date DATETIME2,
Expected_Delivery_Date DATETIME2,
Actual_Delivery_Date DATETIME2,
Supplied_Quantity INT,
Procurement_Cost DECIMAL(12,2)
)


-- 6. CREATE PROMOTIONS TABLE

CREATE TABLE Promotions
(
Promo_ID VARCHAR(20),
Promo_Type VARCHAR(50),
Start_Date DATETIME2,
End_Date DATETIME2,
Target_Category VARCHAR(100),
Promo_Budget DECIMAL(12,2)
)


-- 7. CREATE CUSTOMER MASTER TABLE

CREATE TABLE Customer_Master
(
Customer_ID VARCHAR(20),
City VARCHAR(100),
Signup_Date DATETIME2,
Customer_Type VARCHAR(50),
Customer_ID_Status VARCHAR(30),
Customer_Conflict_Flag VARCHAR(30),
City_Status VARCHAR(30),
Signup_Date_Status VARCHAR(30)
)


 /* IMPORT CLEANED DATA

ALL 7 Python-cleaned tables (Sales_Transactions, Product_Master, Inventory_Daily,
Returns, Vendor_Supply, Promotions, Customer_Master) imported Successfully into
SQL Server for further validation, analysis, KPI calculation and reporting. */


-- VERIFY IMPORTED TABLES AND ROW COUNT

SELECT 'Sales_Transactions' AS Table_Name, COUNT(*) AS Row_Count
FROM dbo.Sales_Transactions

UNION ALL

SELECT 'Product_Master', COUNT(*)
FROM dbo.Product_Master

UNION ALL

SELECT 'Inventory_Daily', COUNT(*)
FROM dbo.Inventory_Daily

UNION ALL

SELECT 'Returns', COUNT(*)
FROM dbo.Returns

UNION ALL

SELECT 'Vendor_Supply', COUNT(*)
FROM dbo.Vendor_Supply

UNION ALL

SELECT 'Promotions', COUNT(*)
FROM dbo.Promotions

UNION ALL

SELECT 'Customer_Master', COUNT(*)
FROM dbo.Customer_Master


-- DOUBLE CHECK IMPORTED TABLES, ROW COUNT AND COLUMN COUNT

WITH Table_Row_Count AS
(
SELECT
t.object_id,
t.name AS Table_Name,
SUM(p.rows) AS Row_Count
FROM sys.tables t
INNER JOIN sys.partitions p
ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
AND t.name IN
(
'Sales_Transactions',
'Product_Master',
'Inventory_Daily',
'Returns',
'Vendor_Supply',
'Promotions',
'Customer_Master'
)
GROUP BY t.object_id, t.name
),
Table_Column_Count AS
(
SELECT
object_id,
COUNT(*) AS Column_Count
FROM sys.columns
GROUP BY object_id
)
SELECT
r.Table_Name,
r.Row_Count,
c.Column_Count
FROM Table_Row_Count r
INNER JOIN Table_Column_Count c
ON r.object_id = c.object_id
ORDER BY r.Table_Name


/* ============================================================
   RETAIL CHAIN BUSINESS ANALYSIS
   ============================================================ */

-- 1. PROFIT LEAKAGE ANALYSIS

-- CALCULATE NET PROFIT BY SKU

SELECT
s.SKU_ID,
p.SKU_Name,
p.Category,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
- ISNULL(r.Return_Loss, 0)
) AS Net_Profit
FROM dbo.Sales_Transactions AS s
INNER JOIN dbo.Product_Master AS p
ON s.SKU_ID = p.SKU_ID
LEFT JOIN
(
SELECT
Order_ID,
SKU_ID,
SUM(Refund_Amount) AS Return_Loss
FROM dbo.Returns
WHERE LOWER(Return_Status) = 'approved'
GROUP BY
Order_ID,
SKU_ID
) AS r
ON s.Order_ID = r.Order_ID
AND s.SKU_ID = r.SKU_ID
GROUP BY
s.SKU_ID,
p.SKU_Name,
p.Category
ORDER BY
Net_Profit ASC


-- 2. Return Analysis

SELECT
r.SKU_ID,
p.SKU_Name,
p.Category,
COUNT(r.Return_ID) AS Total_Returns,
SUM(r.Refund_Amount) AS Total_Refund_Amount
FROM dbo.Returns AS r
INNER JOIN dbo.Product_Master AS p
ON r.SKU_ID = p.SKU_ID
WHERE LOWER(r.Return_Status) = 'approved'
GROUP BY
r.SKU_ID,
p.SKU_Name,
p.Category
ORDER BY
Total_Refund_Amount DESC


-- 3. Stockout Loss Estimation

SELECT
i.SKU_ID,
i.Store_ID,
COUNT(*) AS Stockout_Days,
AVG(s.Quantity * s.Selling_Price) AS Average_Daily_Sales_Value,
COUNT(*) * AVG(s.Quantity * s.Selling_Price) AS Estimated_Stockout_Loss
FROM dbo.Inventory_Daily AS i
LEFT JOIN dbo.Sales_Transactions AS s
ON i.SKU_ID = s.SKU_ID
AND i.Store_ID = s.Store_ID
WHERE i.Closing_Stock = 0
GROUP BY
i.SKU_ID,
i.Store_ID
ORDER BY
Estimated_Stockout_Loss DESC


-- 4. Promotion ROI

SELECT
s.Promo_ID,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
) AS Net_Revenue,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
) AS Gross_Profit,
pr.Promo_Budget,
(
(
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
)
- pr.Promo_Budget
)
/
NULLIF(pr.Promo_Budget,0)
) * 100 AS Promo_ROI_Percent
FROM dbo.Sales_Transactions AS s
INNER JOIN dbo.Product_Master AS p
ON s.SKU_ID = p.SKU_ID
INNER JOIN dbo.Promotions AS pr
ON s.Promo_ID = pr.Promo_ID
WHERE s.Promo_ID IS NOT NULL
GROUP BY
s.Promo_ID,
pr.Promo_Budget
ORDER BY
Promo_ROI_Percent DESC


-- 5. Vendor Performance & Lead Times

SELECT
Vendor_ID,
COUNT(PO_ID) AS Total_Orders,
AVG(DATEDIFF(DAY, PO_Date, Actual_Delivery_Date)) AS Average_Lead_Time_Days,
SUM(CASE
WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1
ELSE 0
END) AS Delayed_Orders,
(
SUM(CASE
WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1
ELSE 0
END) * 100.0
/
NULLIF(COUNT(PO_ID),0)
) AS Delay_Percentage
FROM dbo.Vendor_Supply
WHERE Actual_Delivery_Date IS NOT NULL
GROUP BY
Vendor_ID
ORDER BY
Delay_Percentage DESC


-- 6. Customer Cohort + Repeat Purchase

-- 6.1 REPEAT PURCHASE

SELECT
Customer_ID,
COUNT(DISTINCT Order_ID) AS Total_Orders,
MIN(Order_Date) AS First_Order_Date,
MAX(Order_Date) AS Last_Order_Date,
CASE
WHEN COUNT(DISTINCT Order_ID) > 1 THEN 'Repeat Customer'
ELSE 'One-Time Customer'
END AS Customer_Type
FROM dbo.Sales_Transactions
WHERE Customer_ID IS NOT NULL
GROUP BY
Customer_ID
ORDER BY
Total_Orders DESC


-- 6B. Customer Cohort Analysis

SELECT
Customer_ID,
MIN(Order_Date) AS Cohort_Month,
COUNT(DISTINCT Order_ID) AS Total_Orders
FROM dbo.Sales_Transactions
WHERE Customer_ID IS NOT NULL
AND Order_Date IS NOT NULL
GROUP BY
Customer_ID
ORDER BY
Cohort_Month,
Customer_ID


/* ============================================================
   MANDATORY SQL TASKS
   ============================================================ */

-- 1. Top 10 Profit-Leaking SKUs

SELECT TOP 10
s.SKU_ID,
p.SKU_Name,
p.Category,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
- ISNULL(r.Return_Loss, 0)
) AS Net_Profit
FROM dbo.Sales_Transactions AS s
INNER JOIN dbo.Product_Master AS p
ON s.SKU_ID = p.SKU_ID
LEFT JOIN
(
SELECT
Order_ID,
SKU_ID,
SUM(Refund_Amount) AS Return_Loss
FROM dbo.Returns
WHERE LOWER(Return_Status) = 'approved'
GROUP BY
Order_ID,
SKU_ID
) AS r
ON s.Order_ID = r.Order_ID
AND s.SKU_ID = r.SKU_ID
GROUP BY
s.SKU_ID,
p.SKU_Name,
p.Category
ORDER BY
Net_Profit ASC


-- 2. Stores with Highest Discount Abuse

SELECT
Store_ID,
COUNT(Order_ID) AS Total_Orders,
SUM(Discount_Amount) AS Total_Discount_Amount,
SUM(Quantity * Selling_Price) AS Gross_Sales,
(
SUM(Discount_Amount) * 100.0
/
NULLIF(SUM(Quantity * Selling_Price),0)
) AS Discount_Rate_Percent
FROM dbo.Sales_Transactions
GROUP BY
Store_ID
ORDER BY
Discount_Rate_Percent DESC


-- 3. Category-wise Return Contribution to Loss

SELECT
p.Category,
COUNT(r.Return_ID) AS Total_Returns,
SUM(r.Refund_Amount) AS Total_Return_Loss,
(
SUM(r.Refund_Amount) * 100.0
/
NULLIF(SUM(SUM(r.Refund_Amount)) OVER (),0)
) AS Return_Loss_Contribution_Percent
FROM dbo.Returns AS r
INNER JOIN dbo.Product_Master AS p
ON r.SKU_ID = p.SKU_ID
WHERE LOWER(r.Return_Status) = 'approved'
GROUP BY
p.Category
ORDER BY
Total_Return_Loss DESC


-- 4. Promotion-wise Profitability Ranking

SELECT
s.Promo_ID,
pr.Promo_Budget,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
) AS Net_Revenue,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
) AS Gross_Profit,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
) - pr.Promo_Budget AS Net_Promotion_Profit,
RANK() OVER (
ORDER BY
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
- (s.Quantity * p.Unit_Cost)
) - pr.Promo_Budget DESC
) AS Profitability_Rank
FROM dbo.Sales_Transactions AS s
INNER JOIN dbo.Product_Master AS p
ON s.SKU_ID = p.SKU_ID
INNER JOIN dbo.Promotions AS pr
ON s.Promo_ID = pr.Promo_ID
WHERE s.Promo_ID IS NOT NULL
GROUP BY
s.Promo_ID,
pr.Promo_Budget
ORDER BY
Profitability_Rank


-- 5. Vendor Delay Heatmap Dataset

SELECT
Vendor_ID,
MONTH(PO_Date) AS Order_Month,
COUNT(PO_ID) AS Total_Orders,
SUM(
CASE
WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1
ELSE 0
END
) AS Delayed_Orders,
(
SUM(
CASE
WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1
ELSE 0
END
) * 100.0
/
NULLIF(COUNT(PO_ID),0)
) AS Delay_Percentage
FROM dbo.Vendor_Supply
WHERE Actual_Delivery_Date IS NOT NULL
AND PO_Date IS NOT NULL
GROUP BY
Vendor_ID,
MONTH(PO_Date)
ORDER BY
Vendor_ID,
Order_Month


-- 6. Stockout Frequency per SKU-Store

SELECT
SKU_ID,
Store_ID,
COUNT(*) AS Stockout_Days
FROM dbo.Inventory_Daily
WHERE Closing_Stock = 0
GROUP BY
SKU_ID,
Store_ID
ORDER BY
Stockout_Days DESC


-- 7. Customer Cohorts - Month 0, 1, 2 Repeat Rate

WITH CustomerCohort AS
(
SELECT
Customer_ID,
DATEFROMPARTS(
YEAR(MIN(Order_Date)),
MONTH(MIN(Order_Date)),
1
) AS Cohort_Month
FROM dbo.Sales_Transactions
WHERE Customer_ID IS NOT NULL
AND Order_Date IS NOT NULL
GROUP BY
Customer_ID
),
CustomerActivity AS
(
SELECT DISTINCT
s.Customer_ID,
c.Cohort_Month,
DATEDIFF(
MONTH,
c.Cohort_Month,
DATEFROMPARTS(
YEAR(s.Order_Date),
MONTH(s.Order_Date),
1
)
) AS Cohort_Index
FROM dbo.Sales_Transactions AS s
INNER JOIN CustomerCohort AS c
ON s.Customer_ID = c.Customer_ID
WHERE s.Order_Date IS NOT NULL
),
CohortSummary AS
(
SELECT
Cohort_Month,
COUNT(DISTINCT CASE
WHEN Cohort_Index = 0 THEN Customer_ID
END) AS Month_0_Customers,
COUNT(DISTINCT CASE
WHEN Cohort_Index = 1 THEN Customer_ID
END) AS Month_1_Customers,
COUNT(DISTINCT CASE
WHEN Cohort_Index = 2 THEN Customer_ID
END) AS Month_2_Customers
FROM CustomerActivity
GROUP BY
Cohort_Month
)
SELECT
Cohort_Month,
Month_0_Customers,
Month_1_Customers,
Month_2_Customers,
CAST(
Month_1_Customers * 100.0 /
NULLIF(Month_0_Customers,0)
AS DECIMAL(10,2)
) AS Month_1_Repeat_Rate,
CAST(
Month_2_Customers * 100.0 /
NULLIF(Month_0_Customers,0)
AS DECIMAL(10,2)
) AS Month_2_Repeat_Rate
FROM CohortSummary
ORDER BY
Cohort_Month


-- 8. RFM Scoring using SQL

WITH AnalysisDate AS
(
SELECT
MAX(Order_Date) AS Max_Order_Date
FROM dbo.Sales_Transactions
),
CustomerRFM AS
(
SELECT
s.Customer_ID,
DATEDIFF(DAY,MAX(s.Order_Date),a.Max_Order_Date) AS Recency_Days,
COUNT(DISTINCT s.Order_ID) AS Frequency,
SUM(
(s.Quantity * s.Selling_Price)
- s.Discount_Amount
) AS Monetary_Value
FROM dbo.Sales_Transactions AS s
CROSS JOIN AnalysisDate AS a
WHERE s.Customer_ID IS NOT NULL
AND s.Order_Date IS NOT NULL
GROUP BY
s.Customer_ID,
a.Max_Order_Date
),
RFMScored AS
(
SELECT
Customer_ID,
Recency_Days,
Frequency,
Monetary_Value,
NTILE(5) OVER (
ORDER BY Recency_Days ASC
) AS R_Score,
NTILE(5) OVER (
ORDER BY Frequency ASC
) AS F_Score,
NTILE(5) OVER (
ORDER BY Monetary_Value ASC
) AS M_Score
FROM CustomerRFM
)
SELECT
Customer_ID,
Recency_Days,
Frequency,
Monetary_Value,
R_Score,
F_Score,
M_Score,
CONCAT(R_Score,F_Score,M_Score) AS RFM_Score
FROM RFMScored
ORDER BY
R_Score DESC,
F_Score DESC,
M_Score DESC


/* ============================================================
   RETAIL CHAIN PROFIT LEAKAGE & DEMAND OPTIMIZATION
   SQL ANALYSIS
   ============================================================

 1. DATABASE CREATION

 2. DATABASE SELECTION

 3. TABLE CREATION

 4. IMPORT CLEANED DATA

 5. DATA VERIFICATION

 6. BUSINESS ANALYSIS

 7. MANDATORY SQL TASKS

          END  */