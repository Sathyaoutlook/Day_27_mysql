-- 7. Time-Based Revenue Analysis

CREATE DATABASE TimeRevenueDB;
USE TimeRevenueDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  order_date DATE,
  amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, '2024-01-10', 15000),
(2, '2024-01-22', 12000),
(3, '2024-02-14', 20000),
(4, '2024-03-05', 25000),
(5, '2024-03-22', 18000),
(6, '2024-04-10', 30000),
(7, '2024-05-15', 22000),
(8, '2024-06-01', 27000),
(9, '2024-07-10', 19000),
(10, '2024-08-20', 35000);

SELECT 
  EXTRACT(DAY FROM order_date) AS order_day,
  EXTRACT(WEEK FROM order_date) AS order_week,
  EXTRACT(MONTH FROM order_date) AS order_month,
  EXTRACT(QUARTER FROM order_date) AS order_quarter,
  EXTRACT(YEAR FROM order_date) AS order_year,
  SUM(amount) AS total_revenue
FROM Orders
GROUP BY order_year, order_quarter, order_month, order_week, order_day
ORDER BY order_year, order_quarter, order_month, order_week, order_day;

SELECT 
  EXTRACT(QUARTER FROM order_date) AS quarter,
  SUM(amount) AS quarterly_revenue
FROM Orders
GROUP BY quarter
ORDER BY quarter;

SELECT 
  EXTRACT(MONTH FROM order_date) AS month,
  SUM(amount) AS revenue
FROM Orders
GROUP BY month
ORDER BY revenue DESC
LIMIT 1;
