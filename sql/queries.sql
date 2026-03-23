-- Total Revenue
SELECT SUM(Sales) AS total_revenue
FROM sales;

-- Top Products
SELECT Product_Name, SUM(Sales) AS revenue
FROM sales
GROUP BY Product_Name
ORDER BY revenue DESC
LIMIT 10;

-- Region Performance
SELECT Region, SUM(Sales) AS revenue, SUM(Profit) AS profit
FROM sales
GROUP BY Region;

-- Monthly Trend
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS month,
       SUM(Sales) AS revenue
FROM sales
GROUP BY month
ORDER BY month;