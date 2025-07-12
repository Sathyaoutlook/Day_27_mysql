-- 11. Financial Year Revenue Dashboard

CREATE DATABASE FinancialYearDB;
USE FinancialYearDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  order_date DATE,
  amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, '2023-03-25', 15000),
(2, '2023-04-10', 25000),
(3, '2023-05-12', 30000),
(4, '2023-07-18', 27000),
(5, '2023-10-05', 32000),
(6, '2024-01-20', 40000),
(7, '2024-03-29', 45000),
(8, '2024-04-02', 20000),
(9, '2024-05-15', 22000),
(10, '2024-06-01', 28000);

WITH FinancialPeriod AS (
  SELECT 
    order_id,
    order_date,
    amount,
    CASE 
      WHEN MONTH(order_date) >= 4 THEN YEAR(order_date)
      ELSE YEAR(order_date) - 1
    END AS fiscal_year,
    MONTH(order_date) AS month
  FROM Orders
)
SELECT 
  fiscal_year,
  month,
  SUM(amount) AS monthly_revenue
FROM FinancialPeriod
GROUP BY fiscal_year, month
ORDER BY fiscal_year, month;
