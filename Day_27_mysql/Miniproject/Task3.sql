-- 3. Monthly Sales Summary Report

CREATE DATABASE MonthlySalesDB;
USE MonthlySalesDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  order_date DATE,
  amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 'Amit Jain', '2024-01-12', 22000),
(2, 'Neha Rathi', '2024-01-25', 18000),
(3, 'Vikram Joshi', '2024-02-14', 16000),
(4, 'Seema Nair', '2024-02-28', 39000),
(5, 'Ravi Kumar', '2024-03-15', 27000),
(6, 'Meena Rao', '2024-03-20', 28000);

SELECT 
  YEAR(order_date) AS year,
  MONTH(order_date) AS month,
  COUNT(*) AS total_orders,
  SUM(amount) AS total_revenue
FROM Orders
GROUP BY year, month
HAVING total_revenue > 50000
ORDER BY year, month;
