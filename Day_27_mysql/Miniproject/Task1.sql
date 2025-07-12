-- 1. Retail Sales Data Warehouse

CREATE DATABASE RetailSalesDW;
USE RetailSalesDW;

CREATE TABLE Dim_Product (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category VARCHAR(50)
);

CREATE TABLE Dim_Customer (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  segment VARCHAR(50)
);

CREATE TABLE Dim_Time (
  time_id INT PRIMARY KEY,
  order_date DATE,
  month_name VARCHAR(20),
  year INT
);

CREATE TABLE Dim_Location (
  location_id INT PRIMARY KEY,
  city VARCHAR(50),
  state VARCHAR(50),
  region VARCHAR(50)
);

CREATE TABLE Fact_Sales (
  sale_id INT PRIMARY KEY,
  product_id INT,
  customer_id INT,
  time_id INT,
  location_id INT,
  quantity INT,
  total_amount DECIMAL(10,2),
  FOREIGN KEY (product_id) REFERENCES Dim_Product(product_id),
  FOREIGN KEY (customer_id) REFERENCES Dim_Customer(customer_id),
  FOREIGN KEY (time_id) REFERENCES Dim_Time(time_id),
  FOREIGN KEY (location_id) REFERENCES Dim_Location(location_id)
);

INSERT INTO Dim_Product VALUES
(1, 'Shampoo', 'Personal Care'),
(2, 'Notebook', 'Stationery'),
(3, 'Pen', 'Stationery');

INSERT INTO Dim_Customer VALUES
(101, 'Ravi Kumar', 'Gold'),
(102, 'Priya Mehra', 'Silver'),
(103, 'Anil Singh', 'Bronze');

INSERT INTO Dim_Time VALUES
(201, '2024-01-15', 'January', 2024),
(202, '2024-02-10', 'February', 2024),
(203, '2024-03-05', 'March', 2024);

INSERT INTO Dim_Location VALUES
(301, 'Mumbai', 'Maharashtra', 'West'),
(302, 'Chennai', 'Tamil Nadu', 'South'),
(303, 'Delhi', 'Delhi', 'North');

INSERT INTO Fact_Sales VALUES
(1001, 1, 101, 201, 301, 2, 300.00),
(1002, 2, 102, 202, 302, 5, 125.00),
(1003, 3, 103, 203, 303, 10, 100.00),
(1004, 2, 101, 203, 303, 3, 75.00),
(1005, 1, 102, 202, 302, 1, 150.00);

SELECT product_name, SUM(quantity) AS total_units_sold
FROM Fact_Sales fs
JOIN Dim_Product dp ON fs.product_id = dp.product_id
GROUP BY product_name
ORDER BY total_units_sold DESC
LIMIT 3;

SELECT dt.month_name, dt.year, SUM(fs.total_amount) AS monthly_revenue
FROM Fact_Sales fs
JOIN Dim_Time dt ON fs.time_id = dt.time_id
GROUP BY dt.year, dt.month_name
ORDER BY dt.year, FIELD(dt.month_name, 'January','February','March','April','May','June','July','August','September','October','November','December');

SELECT segment, SUM(total_amount) AS total_spent
FROM Fact_Sales fs
JOIN Dim_Customer dc ON fs.customer_id = dc.customer_id
GROUP BY segment
ORDER BY total_spent DESC;
