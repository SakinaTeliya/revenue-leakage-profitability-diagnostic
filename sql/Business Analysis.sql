USE revenue_project;
SELECT 
    Country,
    SUM(Revenue) AS Total_Revenue,
    SUM(CASE WHEN OrderType = 'Cancelled' THEN Revenue ELSE 0 END) AS Returns_Value,
    ROUND(
        SUM(CASE WHEN OrderType = 'Cancelled' THEN Revenue ELSE 0 END) / SUM(Revenue) * 100, 
        2
    ) AS Return_Rate_Percent
FROM online_retail
GROUP BY Country
ORDER BY Return_Rate_Percent ASC;
SELECT 
    Description,
    SUM(Revenue) AS Total_Revenue,
    RANK() OVER (ORDER BY SUM(Revenue) DESC) AS Revenue_Rank
FROM online_retail
WHERE OrderType = 'Normal' AND ProductCategory = 'Product'
GROUP BY Description
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT 
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
    SUM(Revenue) AS Monthly_Revenue,
    SUM(SUM(Revenue)) OVER (ORDER BY DATE_FORMAT(InvoiceDate, '%Y-%m')) AS Running_Total_Revenue
FROM online_retail
WHERE OrderType = 'Normal'
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY Month;
SELECT 
    CustomerType,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(SUM(Revenue) / COUNT(DISTINCT Invoice), 2) AS Avg_Order_Value
FROM online_retail
WHERE OrderType = 'Normal'
GROUP BY CustomerType;