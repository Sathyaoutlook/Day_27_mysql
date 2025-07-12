-- 6. Regional Revenue Tracker

CREATE DATABASE RegionalRevenueDB;
USE RegionalRevenueDB;

CREATE TABLE Dim_Location (
  location_id INT PRIMARY KEY,
  city VARCHAR(50),
  region VARCHAR(50)
);

CREATE TABLE Dim_Customer (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  location_id INT,
  FOREIGN KEY (location_id) REFERENCES Dim_Location(location_id)
);

CREATE TABLE Dim_Product (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category VARCHAR(50)
);

CREATE TABLE Fact_Sales (
  sale_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  quantity INT,
  amount DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES Dim_Customer(customer_id),
  FOREIGN KEY (product_id) REFERENCES Dim_Product(product_id)
);

INSERT INTO Dim_Location VALUES
(1, 'Mumbai', 'West'),
(2, 'Chennai', 'South'),
(3, 'Delhi', 'North');

INSERT INTO Dim_Customer VALUES
(101, 'Ravi Shah', 1),
(102, 'Priya Menon', 2),
(103, 'Amit Rao', 3);

INSERT INTO Dim_Product VALUES
(201, 'TV', 'Electronics'),
(202, 'Printer', 'Electronics'),
(203, 'Pen', 'Stationery');

INSERT INTO Fact_Sales VALUES
(1, 101, 201, 2, 80000),
(2, 102, 202, 1, 15000),
(3, 103, 203, 20, 1000),
(4, 102, 203, 30, 1500),
(5, 101, 202, 1, 15000);

SELECT 
  dl.region,
  dp.category,
  SUM(fs.amount) AS total_revenue
FROM Fact_Sales fs
JOIN Dim_Customer dc ON fs.customer_id = dc.customer_id
JOIN Dim_Location dl ON dc.location_id = dl.location_id
JOIN Dim_Product dp ON fs.product_id = dp.product_id
GROUP BY dl.region, dp.category
HAVING total_revenue > 10000
ORDER BY total_revenue DESC;
