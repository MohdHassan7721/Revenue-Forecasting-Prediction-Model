use revenue_predictionproject;
# Total_Revenue
SELECT SUM(Revenue) AS Total_Revenue
FROM revenue_data;

# Revenue by Region
SELECT Region,
    SUM(Revenue) AS Regional_Revenue
FROM revenue_data
GROUP BY Region
ORDER BY Regional_Revenue DESC;

# Avg Revenue vs Spend
SELECT 
    AVG(Revenue) AS Avg_Revenue,
    AVG(Total_Spend) AS Avg_Spend
FROM revenue_data;

# Profit by Region
SELECT Region,
    SUM(Profit) AS Total_Profit
FROM revenue_data
GROUP BY Region
ORDER BY Total_Profit DESC;

# Revenue per Employee
SELECT Region,
    AVG(Revenue_per_Employee) AS Efficiency
FROM revenue_data
GROUP BY Region
ORDER BY Efficiency DESC;


# Spend vs Revenue Correlation View
SELECT Marketing_Spend, RnD_Spend, Revenue
FROM revenue_data;
