-- 14. Geo-Sales Heatmap Database

CREATE DATABASE GeoSalesDB;
USE GeoSalesDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  city VARCHAR(50),
  state VARCHAR(50),
  amount DECIMAL(10,2)
);

CREATE TABLE dw_sales_by_region (
  region VARCHAR(100),
  total_revenue DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 'Amit Shah', 'Mumbai', 'Maharashtra', 20000),
(2, 'Neha Mehta', 'Pune', 'Maharashtra', 15000),
(3, 'Ravi Kumar', 'Bangalore', 'Karnataka', 30000),
(4, 'Sneha Rao', 'Chennai', 'Tamil Nadu', 25000),
(5, 'Kunal Joshi', 'Lucknow', 'Uttar Pradesh', 18000);

INSERT INTO dw_sales_by_region
SELECT 
  state AS region,
  SUM(amount) AS total_revenue
FROM Orders
GROUP BY state;

SELECT * FROM dw_sales_by_region;
