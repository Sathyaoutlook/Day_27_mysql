-- 15. Payment Method Effectiveness Report

CREATE DATABASE PaymentEffectivenessDB;
USE PaymentEffectivenessDB;

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  payment_method VARCHAR(50),
  amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 'Amit Sharma', 'Credit Card', 15000),
(2, 'Neha Verma', 'UPI', 12000),
(3, 'Ravi Kumar', 'Net Banking', 18000),
(4, 'Sneha Rao', 'UPI', 10000),
(5, 'Kunal Joshi', 'Credit Card', 20000),
(6, 'Pooja Singh', 'Net Banking', 16000),
(7, 'Manoj Das', 'UPI', 9000),
(8, 'Tina Kapoor', 'Credit Card', 22000);

SELECT 
  payment_method,
  COUNT(*) AS total_orders,
  ROUND(AVG(amount), 2) AS average_order_value,
  SUM(amount) AS total_sales
FROM Orders
GROUP BY payment_method
ORDER BY total_sales DESC;
