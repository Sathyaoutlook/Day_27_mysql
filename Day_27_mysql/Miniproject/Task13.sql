-- 13. Category-wise Profit Margin Report

CREATE DATABASE ProfitMarginDB;
USE ProfitMarginDB;

CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category VARCHAR(50),
  cost DECIMAL(10,2)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  product_id INT,
  quantity INT,
  price DECIMAL(10,2),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE profit_report (
  category VARCHAR(50),
  total_revenue DECIMAL(10,2),
  total_cost DECIMAL(10,2),
  profit DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 35000),
(2, 'Monitor', 'Electronics', 8000),
(3, 'Pen', 'Stationery', 5),
(4, 'Notebook', 'Stationery', 20);

INSERT INTO Orders VALUES
(101, 1, 2, 50000),
(102, 2, 3, 12000),
(103, 3, 100, 10),
(104, 4, 50, 25);

INSERT INTO profit_report
SELECT 
  p.category,
  SUM(o.quantity * o.price) AS total_revenue,
  SUM(o.quantity * p.cost) AS total_cost,
  SUM(o.quantity * o.price) - SUM(o.quantity * p.cost) AS profit
FROM Products p
JOIN Orders o ON p.product_id = o.product_id
GROUP BY p.category
HAVING profit > 10000;

SELECT * FROM profit_report;
