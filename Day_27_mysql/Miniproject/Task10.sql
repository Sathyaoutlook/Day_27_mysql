-- 10. Customer Churn Prediction Report

CREATE DATABASE CustomerChurnDB;
USE CustomerChurnDB;

CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  last_purchase_date DATE
);

CREATE TABLE churn_candidates (
  customer_id INT,
  customer_name VARCHAR(100),
  days_inactive INT,
  report_date DATE
);

INSERT INTO Customers VALUES
(1, 'Amit Shah', '2024-02-01'),
(2, 'Neha Mehta', '2024-04-15'),
(3, 'Ravi Kumar', '2024-01-10'),
(4, 'Sneha Rao', '2024-05-20'),
(5, 'Kunal Joshi', '2023-12-05');

INSERT INTO churn_candidates
SELECT 
  customer_id,
  customer_name,
  DATEDIFF(CURDATE(), last_purchase_date) AS days_inactive,
  CURDATE() AS report_date
FROM Customers
WHERE DATEDIFF(CURDATE(), last_purchase_date) > 90;

SELECT * FROM churn_candidates;
