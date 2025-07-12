-- 19. Return and Refund Analytics

CREATE DATABASE ReturnAnalyticsDB;
USE ReturnAnalyticsDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  product_id INT,
  product_name VARCHAR(100),
  category VARCHAR(50),
  order_date DATE,
  amount DECIMAL(10,2)
);

CREATE TABLE Returns (
  return_id INT PRIMARY KEY,
  order_id INT,
  return_date DATE,
  refund_amount DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE return_summary (
  product_id INT,
  product_name VARCHAR(100),
  category VARCHAR(50),
  total_orders INT,
  total_returns INT,
  total_refund DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 101, 'Mobile A1', 'Electronics', '2024-05-01', 20000),
(2, 102, 'Shoes B2', 'Footwear', '2024-05-02', 4000),
(3, 103, 'TV C3', 'Electronics', '2024-05-03', 30000),
(4, 104, 'Shirt D4', 'Apparel', '2024-05-04', 2000),
(5, 105, 'Laptop E5', 'Electronics', '2024-05-05', 50000);

INSERT INTO Returns VALUES
(1, 1, '2024-05-06', 20000),
(2, 3, '2024-05-07', 25000),
(3, 4, '2024-05-08', 2000);

INSERT INTO return_summary
SELECT 
  o.product_id,
  o.product_name,
  o.category,
  COUNT(DISTINCT o.order_id) AS total_orders,
  COUNT(DISTINCT r.return_id) AS total_returns,
  SUM(IFNULL(r.refund_amount, 0)) AS total_refund
FROM Orders o
LEFT JOIN Returns r ON o.order_id = r.order_id
GROUP BY o.product_id, o.product_name, o.category;

SELECT * FROM return_summary;
