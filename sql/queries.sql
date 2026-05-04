-- Revenue by Region
SELECT Region, SUM(Sales) AS total_sales
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;

-- Profit by Region
SELECT Region, SUM(Profit) AS total_profit
FROM sales
GROUP BY Region
ORDER BY total_profit DESC;

-- Revenue by Month
SELECT strftime('%Y-%m', "Order Date") AS order_month,
       SUM(Sales) AS total_sales
FROM sales
GROUP BY order_month
ORDER BY total_sales DESC;

-- Top Products
SELECT "Product Name", SUM(Profit) AS total_profit
FROM sales
GROUP BY "Product Name"
ORDER BY total_profit DESC
LIMIT 5;

-- Avg Shipping Days by Region
SELECT 
  Region,
  AVG(shipping_days) AS avg_shipping_days
FROM sales
GROUP BY Region
ORDER BY avg_shipping_days DESC;

-- Top 5 Cities by Revenue
SELECT 
  City,
  SUM(Sales) AS total_sales
FROM sales
GROUP BY City
ORDER BY total_sales DESC
LIMIT 5;