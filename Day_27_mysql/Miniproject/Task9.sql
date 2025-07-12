-- 9. Product Stock Analysis

CREATE DATABASE ProductStockDB;
USE ProductStockDB;

CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  initial_stock INT,
  threshold INT
);

CREATE TABLE Sales (
  sale_id INT PRIMARY KEY,
  product_id INT,
  quantity_sold INT,
  sale_date DATE,
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE warehouse_alerts (
  product_id INT,
  product_name VARCHAR(100),
  stock_left INT,
  alert_date DATE
);

INSERT INTO Products VALUES
(1, 'Laptop', 50, 10),
(2, 'Mouse', 100, 20),
(3, 'Keyboard', 80, 15);

INSERT INTO Sales VALUES
(101, 1, 40, '2024-06-01'),
(102, 2, 85, '2024-06-02'),
(103, 3, 70, '2024-06-03');

INSERT INTO warehouse_alerts
SELECT 
  p.product_id,
  p.product_name,
  p.initial_stock - IFNULL(SUM(s.quantity_sold), 0) AS stock_left,
  CURDATE() AS alert_date
FROM Products p
LEFT JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.initial_stock, p.threshold
HAVING stock_left < p.threshold;

SELECT * FROM warehouse_alerts;
