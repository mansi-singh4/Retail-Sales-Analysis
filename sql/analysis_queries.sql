/* 
   Retail Sales Analysis – Business Queries
   Database: retail_analysis
   Purpose: Answer business questions for a local startup
    */


/* 
   1. Total Revenue and Total Profit
    */
SELECT
    SUM(s.Quantity * s.Selling_Price) AS Total_Revenue,
    SUM(s.Quantity * (s.Selling_Price - p.Cost_Price)) AS Total_Profit
FROM Sales s
JOIN Products p
    ON s.Product_ID = p.Product_ID;


/* 
   2. Monthly Revenue Trend (Growth & Seasonality)
    */
SELECT
    DATE_FORMAT(s.Order_Date, '%Y-%m') AS Month,
    SUM(s.Quantity * s.Selling_Price) AS Monthly_Revenue
FROM Sales s
GROUP BY Month
ORDER BY Month;


/* 
   3. Top Products by Revenue
    */
SELECT
    p.Product_Name,
    SUM(s.Quantity * s.Selling_Price) AS Revenue
FROM Sales s
JOIN Products p
    ON s.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Revenue DESC;


/* 
   4. Revenue vs Profit by Product
    */
SELECT
    p.Product_Name,
    SUM(s.Quantity * s.Selling_Price) AS Revenue,
    SUM(s.Quantity * (s.Selling_Price - p.Cost_Price)) AS Profit
FROM Sales s
JOIN Products p
    ON s.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Revenue DESC;


/* 
   5. Customer Purchase Frequency
      (Used to identify repeat vs one-time customers)
    */
SELECT
    s.Customer_ID,
    COUNT(DISTINCT s.Order_ID) AS Orders_Count
FROM Sales s
GROUP BY s.Customer_ID
ORDER BY Orders_Count DESC;


/* 
   6. Revenue Contribution by Customer
      (Customer Lifetime Value proxy)
    */
SELECT
    s.Customer_ID,
    SUM(s.Quantity * s.Selling_Price) AS Customer_Revenue
FROM Sales s
GROUP BY s.Customer_ID
ORDER BY Customer_Revenue DESC;


/* 
   7. Area-wise Revenue Performance
    */
SELECT
    c.Area,
    SUM(s.Quantity * s.Selling_Price) AS Revenue
FROM Sales s
JOIN Customers c
    ON s.Customer_ID = c.Customer_ID
GROUP BY c.Area
ORDER BY Revenue DESC;


/* 
   8. Payment Method Usage */
   
SELECT
    s.Payment_Method,
    COUNT(DISTINCT s.Order_ID) AS Total_Orders,
    SUM(s.Quantity * s.Selling_Price) AS Revenue
FROM Sales s
GROUP BY s.Payment_Method
ORDER BY Revenue DESC;
