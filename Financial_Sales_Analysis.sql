
-- FINANCIAL SALES ANALYSIS
-- Project 5: Superstore Sales Analytics

-- 1. Overall Business Performance
SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT "Order ID") AS Total_Orders,
    COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM sales;


-- 2. Sales and Profit by Region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 3. Sales by Product Category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 4. Top 10 Products by Revenue
SELECT
    "Product Name",
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;


-- 5. Customer Segment Performance
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- 6. Profit by Sub-Category
SELECT
    "Sub-Category",
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY "Sub-Category"
ORDER BY Total_Profit ASC;


-- 7. Discount Analysis
SELECT
    Discount,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales
GROUP BY Discount
ORDER BY Discount;


-- 8. Shipping Mode Analysis
SELECT
    "Ship Mode",
    COUNT(DISTINCT "Order ID") AS Total_Orders,
    ROUND(AVG("Shipping Days"), 2) AS Average_Shipping_Days
FROM sales
GROUP BY "Ship Mode";


-- 9. Monthly Sales Performance
SELECT
    strftime('%Y-%m', "Order Date") AS Sales_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM sales
GROUP BY Sales_Month
ORDER BY Sales_Month;
