-- 5. Product Category Performance (Star vs Snowflake)

CREATE DATABASE ProductPerformanceStar;
USE ProductPerformanceStar;

CREATE TABLE Dim_Category (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(50)
);

CREATE TABLE Dim_Product (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category_id INT,
  FOREIGN KEY (category_id) REFERENCES Dim_Category(category_id)
);

CREATE TABLE Fact_Sales (
  sale_id INT PRIMARY KEY,
  product_id INT,
  quantity INT,
  amount DECIMAL(10,2),
  sale_date DATE,
  FOREIGN KEY (product_id) REFERENCES Dim_Product(product_id)
);

INSERT INTO Dim_Category VALUES
(1, 'Electronics'),
(2, 'Stationery');

INSERT INTO Dim_Product VALUES
(101, 'Laptop', 1),
(102, 'Mobile', 1),
(103, 'Notebook', 2);

INSERT INTO Fact_Sales VALUES
(1, 101, 2, 100000.00, '2024-01-15'),
(2, 102, 5, 125000.00, '2024-02-10'),
(3, 103, 10, 1000.00, '2024-02-15'),
(4, 101, 1, 50000.00, '2024-03-01');

SELECT 
  dc.category_name,
  dp.product_name,
  SUM(fs.quantity) AS total_units,
  SUM(fs.amount) AS total_sales
FROM Fact_Sales fs
JOIN Dim_Product dp ON fs.product_id = dp.product_id
JOIN Dim_Category dc ON dp.category_id = dc.category_id
GROUP BY dc.category_name, dp.product_name;

EXPLAIN SELECT 
  dc.category_name,
  dp.product_name,
  SUM(fs.quantity),
  SUM(fs.amount)
FROM Fact_Sales fs
JOIN Dim_Product dp ON fs.product_id = dp.product_id
JOIN Dim_Category dc ON dp.category_id = dc.category_id
GROUP BY dc.category_name, dp.product_name;
