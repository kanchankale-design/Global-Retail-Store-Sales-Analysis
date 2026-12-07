/*
Global Retail Store – Sales & Profitability Analysis
Repository companion SQL examples.

NOTE:
These are representative portfolio queries based on the project table and
reported analysis. They are not claimed to be an exact export of the user's
original SSMS query history. Confirm column names against your local schema
before running. Do not publish raw customer-level data.
*/

USE Global_Retail_Store;
GO

-- 1. Inspect the dataset
SELECT TOP (20) *
FROM dbo.Sales_transactions_2022_2025;
GO

-- 2. Row count and transaction coverage
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Transaction_ID) AS Distinct_Transaction_IDs,
    COUNT(DISTINCT Order_ID) AS Distinct_Orders
FROM dbo.Sales_transactions_2022_2025;
GO

-- 3. Overall sales and profit KPIs
SELECT
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Sales_Amount) AS Average_Transaction_Sales
FROM dbo.Sales_transactions_2022_2025;
GO

-- 4. Sales and profit by product category
SELECT
    Product_Category,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    CASE
        WHEN SUM(Sales_Amount) = 0 THEN 0
        ELSE 100.0 * SUM(Profit) / SUM(Sales_Amount)
    END AS Profit_Margin_Percent
FROM dbo.Sales_transactions_2022_2025
GROUP BY Product_Category
ORDER BY Total_Sales DESC;
GO

-- 5. Sales and profit by sales channel
SELECT
    Sales_Channel,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales_Amount) / NULLIF(COUNT(DISTINCT Order_ID), 0) AS Average_Order_Value
FROM dbo.Sales_transactions_2022_2025
GROUP BY Sales_Channel
ORDER BY Total_Sales DESC;
GO

-- 6. Year-wise sales and profit
SELECT
    YEAR(Order_Date) AS Order_Year,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_transactions_2022_2025
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;
GO

-- 7. Monthly sales trend
SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Sales_Amount) AS Monthly_Sales
FROM dbo.Sales_transactions_2022_2025
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Order_Year, Order_Month;
GO

-- 8. Top 10 products by sales
SELECT TOP (10)
    Product_Name,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_transactions_2022_2025
GROUP BY Product_Name
ORDER BY Total_Sales DESC;
GO

-- 9. Order status summary
SELECT
    Order_Status,
    COUNT(*) AS Transaction_Rows,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_transactions_2022_2025
GROUP BY Order_Status
ORDER BY Transaction_Rows DESC;
GO

-- 10. Missing payment method values
SELECT
    COUNT(*) AS Missing_Payment_Method_Rows
FROM dbo.Sales_transactions_2022_2025
WHERE Payment_Method IS NULL;
GO

-- 11. Potential duplicate transaction IDs (validate before removing)
SELECT
    Transaction_ID,
    COUNT(*) AS Occurrences
FROM dbo.Sales_transactions_2022_2025
GROUP BY Transaction_ID
HAVING COUNT(*) > 1
ORDER BY Occurrences DESC;
GO

-- 12. Discount values requiring review
SELECT
    Discount_Percentage,
    COUNT(*) AS Transaction_Rows,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_transactions_2022_2025
GROUP BY Discount_Percentage
ORDER BY Discount_Percentage;
GO

/*
Before running:
- Check actual column names and data types in your SQL Server database.
- Duplicate IDs are flagged for investigation, not automatic deletion.
- Validate the business meaning of Return_Flag, Order_Status, discounts,
  and profit on returned transactions.
*/
