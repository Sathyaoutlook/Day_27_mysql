-- 2. Online Orders Dashboard (OLTP vs OLAP)

CREATE DATABASE OrdersOLTP;
USE OrdersOLTP;

CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  price DECIMAL(10,2)
);

CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  quantity INT,
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products VALUES
(1, 'Notebook', 25.00),
(2, 'Pen', 10.00),
(3, 'Pencil', 5.00);

INSERT INTO Customers VALUES
(101, 'Amit Sharma'),
(102, 'Neha Gupta'),
(103, 'Raj Malhotra');

INSERT INTO Orders VALUES
(1001, 101, 1, 2, '2024-01-15'),
(1002, 102, 2, 5, '2024-01-18'),
(1003, 101, 3, 10, '2024-02-10'),
(1004, 103, 1, 3, '2024-02-25'),
(1005, 102, 2, 2, '2024-03-05');

SELECT order_id, customer_name, product_name, quantity, order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id
ORDER BY order_date;

CREATE TABLE Orders_Monthly_Summary AS
SELECT 
  YEAR(order_date) AS year,
  MONTH(order_date) AS month,
  p.product_name,
  SUM(quantity) AS total_quantity,
  SUM(quantity * p.price) AS total_sales
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY year, month, p.product_name;

SELECT * FROM Orders_Monthly_Summary;
