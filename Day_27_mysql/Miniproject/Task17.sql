-- 17. Sales Representative Performance Analytics

CREATE DATABASE SalesRepDB;
USE SalesRepDB;

CREATE TABLE SalesReps (
  rep_id INT PRIMARY KEY,
  rep_name VARCHAR(100)
);

CREATE TABLE Sales (
  sale_id INT PRIMARY KEY,
  rep_id INT,
  sale_amount DECIMAL(10,2),
  FOREIGN KEY (rep_id) REFERENCES SalesReps(rep_id)
);

CREATE TABLE rep_performance (
  rep_id INT,
  rep_name VARCHAR(100),
  total_sales DECIMAL(10,2),
  rank_position INT
);

INSERT INTO SalesReps VALUES
(1, 'Amit Singh'),
(2, 'Neha Kapoor'),
(3, 'Ravi Mehta'),
(4, 'Tina Sharma');

INSERT INTO Sales VALUES
(101, 1, 30000),
(102, 1, 25000),
(103, 2, 45000),
(104, 2, 15000),
(105, 3, 20000),
(106, 4, 50000),
(107, 4, 30000);

INSERT INTO rep_performance
SELECT 
  sr.rep_id,
  sr.rep_name,
  SUM(s.sale_amount) AS total_sales,
  ROW_NUMBER() OVER (ORDER BY SUM(s.sale_amount) DESC) AS rank_position
FROM SalesReps sr
JOIN Sales s ON sr.rep_id = s.rep_id
GROUP BY sr.rep_id, sr.rep_name;

SELECT * FROM rep_performance;
