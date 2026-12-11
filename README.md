# Global Retail Store – Sales & Profitability Analysis

## Project Overview
A portfolio learning project analyzing retail transaction data from 2022–2025 using SQL Server and Power BI.

## Dataset
- SQL table: `dbo.Sales_transactions_2022_2025`
- Records: 18,045
- Period: 2022–2025

## Tools
- SQL Server
- SQL Server Management Studio (SSMS)
- Power BI Desktop

## Key Performance Indicators
| KPI | Result |
|---|---:|
| Total Sales | 8,252,141.40 |
| Total Profit | 1,649,386.47 |
| Transaction Rows | 18,045 |
| Distinct Orders | 14,541 |
| Average Order Value | 567.51 |

*The dataset currency unit has not been independently verified.*

## Analysis Performed
- Sales and profit by product category
- Sales channel performance
- Year-wise and monthly sales trends
- Profit by region
- Top products by sales
- Order status and return analysis
- Discount-level profitability
- Average order value by channel
- Data-quality checks

## Dashboard
The Power BI Desktop dashboard contains KPI cards for Total Sales, Total Profit, Total Orders, and Average Order Value, plus visuals for sales by channel, profit by category, top products, profit by region, and monthly sales trends. A Year slicer filters the report across 2022–2025.

## Data Quality Observations
- Repeated Transaction_ID values require validation.
- Some payment-method values are missing.
- Labels such as `Debit Card` and `DebitCard` are inconsistent.
- Region and city names contain spelling/capitalization variations.
- An unusual discount value above 100% requires investigation.
- Order_Status and Return_Flag are not fully aligned.
- Returned records with positive profit require clarification.

These are validation observations, not confirmed errors.

## Privacy
Do not upload raw data containing customer names, customer IDs, email addresses, or other personal information to this public repository. Use anonymized or redacted data.

## Project Status
This is a learning and portfolio project demonstrating SQL querying, data validation, KPI analysis, and Power BI dashboard development. It is not professional client work.

## Project Files
- [SQL analysis examples](sql/retail_sales_analysis_examples.sql)
- [Project Report (PDF)](Global_Retail_Store_SQL_PowerBI_Project_Report.pdf)
- [Power BI Dashboard (.pbix)](Global_Retail_Store_Sales_Dashboard.pbix)
