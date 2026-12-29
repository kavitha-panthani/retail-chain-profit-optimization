# retail-chain-profit-optimization
Retail Chain Profit Leakage & Demand Optimazation - Data Analyst Project


# Retail Chain Profit Leakage & Demand Optimization

## Project Overview

This end-to-end data analytics project focuses on identifying profit leakage and demand-related issues in a retail chain using sales, product, inventory, returns, vendor supply, promotion and customer data.

Although the business generates strong sales and gross profit, profitability is affected by stockouts, product returns, vendor delivery delays, discount-heavy promotions and other operational inefficiencies.

The project transforms raw retail data into a business decision-support solution using Python, SQL Server, Power BI and Tableau.

## Problem Statement

High sales do not always translate into strong profitability. Frequent stockouts, vendor delays, product returns and ineffective promotions create significant financial losses.

The objective is to identify the major causes of profit leakage, evaluate operational performance and provide actionable recommendations through data analysis and interactive dashboards.

## Business Objectives

- Profile, validate and clean seven interconnected retail datasets.
- Identify profit leakage across sales, inventory, returns, promotions and vendors.
- Calculate important business metrics and KPIs.
- Perform SQL-based business analysis.
- Analyze customer purchasing behaviour and customer segments.
- Develop operational dashboards using Power BI.
- Create executive-level analytical dashboards using Tableau.
- Provide actionable recommendations for improving profitability and operational efficiency.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data profiling, validation, cleaning, preparation and analysis |
| Pandas | Data processing, transformation, merging and analysis |
| NumPy | Numerical calculations and conditional operations |
| ReportLab | Automated PDF insights reporting |
| SQL Server | Storage of cleaned datasets and business analytics |
| Power BI | Operational KPI dashboards and performance monitoring |
| Tableau | Executive dashboards and business storytelling |
| Jupyter Notebook | Python analysis and documentation |

## Project Workflow

**1. Python – Data Preparation & Quality Assessment**

- Profiled and validated seven retail datasets.
- Cleaned and standardized dates and identifiers.
- Investigated duplicates, missing values and invalid records.
- Performed cross-table mapping and reliable missing-value recovery.
- Flagged unresolved data-quality issues for traceability.
- Calculated advanced business metrics.
- Performed customer segmentation and automated insight reporting.

**2. SQL Server – Business Analytics**

- Loaded cleaned Sales, Product, Inventory, Returns, Vendor, Promotion and Customer tables.
- Analyzed profit leakage, return loss, stockout loss, promotion ROI and vendor performance.
- Performed analysis of profit-leaking SKUs, discount abuse, return contribution, promotion profitability, vendor delays, stockout frequency and customer cohorts.
- Used JOINs, CTEs, aggregations, CASE statements, ranking and date analysis.

**3. Power BI – Operational Dashboard**

Developed dashboards covering:

- Business KPIs and sales performance.
- Daily sales trends and category margins.
- Returns and stockout analysis.
- Promotion performance and ROI.
- Vendor delivery performance.

**4. Tableau – Executive Storytelling**

Developed four analytical dashboard sections:

- Executive Summary.
- Store Performance Quadrant.
- Promotions Analysis.
- Vendor & Inventory Analysis.

These dashboards provide management with a consolidated view of profitability, operational losses and areas requiring corrective action.

## Dataset Overview

The project uses seven interconnected retail datasets.

| Dataset | Original Records | Cleaned Records |
|---|---:|---:|
| Sales Transactions | 81,600 | 74,724 |
| Product Master | 1,218 | 1,202 |
| Inventory Daily | 50,500 | 50,032 |
| Returns | 4,701 | 4,612 |
| Vendor Supply | 30,450 | 30,083 |
| Promotions | 210 | 202 |
| Customer Master | 15,300 | 15,019 |
| **Total** | **183,969** | **175,874** |

## Key Business KPIs

| KPI | Result |
|---|---:|
| Total Sales | ₹26.68M |
| Gross Profit | ₹6.69M |
| Net Profit | -₹9.27M |
| Gross Margin | 25.09% |
| Stockout Loss | ₹14.33M |
| Return Loss | ₹1.64M |
| Return Records | 4,612 |
| Return Rate | 6.20% |
| Delayed Vendors | 120 |
| Delayed Purchase Orders | Approximately 9K |
| Average Vendor Delay | Approximately 3.7 days |
| Promotion ROI | -96.44% |
| Profitable Promotions | 0 |

## Key Business Insights

**1. Profitability and Profit Leakage**

Total sales of approximately ₹26.68M and gross profit of ₹6.69M do not translate into positive net profit. The reported net profit is approximately -₹9.27M, indicating significant profit leakage.

**2. Stockout Loss**

Stockout loss of approximately ₹14.33M is the largest identified leakage area. Inventory availability and store-level stockout management require priority attention.

**3. Returns Analysis**

The analysis identified 4,612 return records, a return rate of 6.20% and return loss of approximately ₹1.64M. Quality issues and late delivery are among the major return-related concerns.

**4. Vendor Performance**

The Power BI dashboard highlights 120 delayed vendors and approximately 9K delayed purchase orders. Tableau analysis also demonstrates the relationship between vendor delays, stockout events and stockout losses.

**5. Promotion Performance**

The overall promotion ROI is approximately -96.44%, with no profitable promotions identified in the dashboard analysis. High sales volume does not necessarily indicate strong promotional profitability.

**6. Store Performance**

The Tableau Store Performance dashboard identifies stores with high stockout losses and weak net margins, helping management prioritize corrective actions.

## Dashboard Highlights

### Power BI – Operational Analysis

- Total Sales: ₹26.68M
- Gross Profit: ₹6.69M
- Net Profit: -₹9.27M
- Stockout Loss: ₹14.33M
- Return Loss: ₹1.64M
- Delayed Vendors: 120
- Promotion ROI: -96.44%

### Tableau – Executive Analysis

- Executive profitability and leakage analysis.
- Store-level sales and net margin comparison.
- Promotion volume versus profit analysis.
- Vendor and inventory performance analysis.
- Stockout Events: 1,293.
- On-time Vendor Percentage: 70.4%.

## Business Recommendations

1. **Reduce Stockouts:** Implement store and SKU-level reorder alerts, safety-stock planning and exception monitoring.
2. **Improve Vendor Performance:** Monitor vendor delivery reliability through scorecards and take corrective action against repeatedly delayed suppliers.
3. **Control Returns:** Address product quality issues, packaging, order accuracy and late-delivery causes.
4. **Optimize Promotions:** Evaluate promotions using incremental profit and ROI rather than sales volume alone.
5. **Improve Store Performance:** Prioritize stores and SKUs with high stockout losses and weak net margins.
6. **Strengthen Data Quality:** Maintain data validation, traceability and a trusted analytical model for reliable reporting.

## Project Screenshots

### Cleaned Sales Transactions Data

![Cleaned Sales Transactions Data](Screenshots/01_Cleaned_Sales_Transactions_Data.png)

### Data Quality Report

![Data Quality Report](Screenshots/02_Data_Quality_Report.png)

## Repository Contents

- **Python:** Data profiling, validation and cleaning Jupyter Notebook.
- **SQL:** SQL business analysis scripts.
- **PowerBI:** Operational retail analytics dashboard.
- **Tableau:** Executive and operational analysis dashboards.
- **Presentation:** Project presentation.
- **Screenshots:** Selected project screenshots.
- **Documentation:** Detailed project documentation.


## Project Documentation

[View Project Documentation (PDF)](Documentation/Retail_Chain_Project_Documentation.pdf)

## Conclusion

This project demonstrates how Python, SQL Server, Power BI and Tableau can be combined to transform raw retail data into meaningful business insights.

The analysis shows that strong revenue generation alone is not sufficient to ensure profitability. Stockouts, vendor delays, returns and ineffective promotions are important areas requiring management attention.

The overall objective is to convert strong sales into sustainable profit through better inventory management, improved vendor reliability, effective return control and promotion optimization.

---

**Presented by: Kavitha Panthani**
