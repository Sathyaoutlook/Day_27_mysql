-- 12. Daily ETL Pipeline Simulation

CREATE DATABASE DailyETLDB;
USE DailyETLDB;

CREATE TABLE raw_orders (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  total_amount DECIMAL(10,2)
);

CREATE TABLE dw_orders (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  total_amount DECIMAL(10,2),
  load_date DATE
);

CREATE TABLE etl_logs (
  job_id INT AUTO_INCREMENT PRIMARY KEY,
  status VARCHAR(50),
  job_date DATE
);

INSERT INTO raw_orders VALUES
(1, 'amit sharma', 25450.456),
(2, 'neha verma', 13400.333),
(3, 'rahul mehra', 4800.499);


INSERT INTO dw_orders
SELECT 
  order_id,
  UPPER(customer_name),
  ROUND(total_amount, 2),
  CURDATE()
FROM raw_orders;


INSERT INTO etl_logs (status, job_date)
VALUES ('SUCCESS', CURDATE());

SELECT * FROM dw_orders;
SELECT * FROM etl_logs;
