-- 4. Customer Segmentation for Marketing

CREATE DATABASE CustomerSegmentationDB;
USE CustomerSegmentationDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  customer_name VARCHAR(100),
  amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 101, 'Amit Sharma', 12000),
(2, 101, 'Amit Sharma', 18000),
(3, 102, 'Neha Verma', 16000),
(4, 103, 'Ravi Nair', 14000),
(5, 104, 'Priya Mehra', 8000),
(6, 104, 'Priya Mehra', 5000);

CREATE TABLE customer_segments (
  customer_id INT,
  customer_name VARCHAR(100),
  total_purchase DECIMAL(10,2),
  segment VARCHAR(20)
);

INSERT INTO customer_segments
SELECT 
  customer_id,
  customer_name,
  SUM(amount) AS total_purchase,
  CASE 
    WHEN SUM(amount) > 30000 THEN 'Gold'
    WHEN SUM(amount) BETWEEN 15000 AND 30000 THEN 'Silver'
    ELSE 'Bronze'
  END AS segment
FROM Orders
GROUP BY customer_id, customer_name;

SELECT * FROM customer_segments;
