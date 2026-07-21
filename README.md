# Revenue Leakage & Profitability Diagnostic

An end-to-end data analytics project diagnosing where a growing e-commerce business loses revenue and profitability — built using Excel, SQL, and Power BI on a real transactional dataset of 1M+ records.

## Business Problem

Revenue growth alone doesn't guarantee healthy profitability. This project investigates a UK-based online retailer's transaction data to answer:
- Where is revenue being lost to returns/cancellations, and is it concentrated in specific markets?
- Which products genuinely drive revenue (excluding admin/shipping noise)?
- Is there a seasonal pattern worth planning around?
- Do registered customers behave differently from guest checkouts?

## Dataset

**Source:** [Online Retail II Dataset (UCI Machine Learning Repository / Kaggle)](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
**Size:** 1,067,371 transaction records, Dec 2009 – Dec 2011
**Note:** The raw dataset is not included in this repo due to file size (100MB+). It is publicly available at the link above.

## Tools Used

- **Excel** — Data cleaning, pivot tables, VLOOKUP-based analysis, initial exploration
- **MySQL** — Full-dataset cleaning and analysis using GROUP BY, CASE WHEN, RANK() window functions, running totals
- **Power BI** — Interactive 2-page dashboard with KPIs, trend analysis, and business recommendations

## Methodology

### 1. Excel — Initial Exploration
Built helper columns (Order Type, Product Category, Customer Type) using IF/LEFT/SEARCH formulas to classify transactions. Used Pivot Tables and VLOOKUP to calculate return rates by country and identify top-selling products.

![Return Rate Analysis](images/Return_analysis.png)
![Top Products Pivot](images/Top_products_pivot_chart.png)
![Monthly Trend](images/Monthly_trend_pivot_chart.png)

**Key limitation discovered:** Excel's 1,048,576-row limit silently truncated ~18,796 rows of the original dataset — a real-world data integrity issue that led directly to migrating the full analysis into SQL.

### 2. SQL — Full-Scale Analysis
Loaded the complete dataset (1,067,371 rows) into MySQL and rebuilt all calculations using SQL, avoiding Excel's row limit entirely. Key techniques used:
- `GROUP BY` + `CASE WHEN` for return rate analysis by country
- `RANK() OVER()` window function for product ranking
- `DATE_FORMAT()` + nested window functions for monthly trend and running totals
- `COUNT(DISTINCT)` for customer segmentation and average order value

See [`/sql`](sql/) for all query scripts.

### 3. Power BI — Dashboard
Built a 2-page interactive dashboard: an Executive Summary (KPIs, return rates by country, monthly trend) and a Deep Insights page (top products, customer segmentation, written recommendations).

![Power BI Executive Summary](images/PowerBI_Executive_Summary.png)
![Power BI Deep Insights](images/PowerBI_Deep_Insights.png)

## Key Findings

1. **Revenue Leakage:** While the UK drives the largest absolute return volume, smaller markets (Singapore, Hong Kong, Norway, Malta) show disproportionately high return rates (50–92%), suggesting localized fulfillment or product-fit issues worth investigating before further market expansion.
2. **Seasonality:** Revenue consistently peaks in October–November each year, indicating pre-holiday demand — useful for inventory and staffing planning.
3. **Customer Value:** Registered customers spend ~23% more per order (₹479.88 AOV) than guest checkouts (₹367.24 AOV), suggesting account-creation incentives could meaningfully lift average order value.

**Recommendation:** Prioritize fulfillment audits in high-return-rate small markets before scaling marketing spend there, and test guest-to-registered conversion incentives at checkout.

## Repository Structure
├── sql/ → All SQL analysis scripts
├── powerbi/ → Power BI dashboard (.pbix)
├── images/ → Screenshots referenced in this README
└── README.md

## Author

Sakina Teliya — MBA Business Analytics & Data Science
