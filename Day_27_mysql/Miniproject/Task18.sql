-- 18. Flash Sales Impact Report

CREATE DATABASE FlashSalesDB;
USE FlashSalesDB;

CREATE TABLE Sales (
  sale_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  sale_date DATE,
  sale_amount DECIMAL(10,2)
);

CREATE TABLE flash_sale_summary (
  period VARCHAR(50),
  total_revenue DECIMAL(10,2)
);

INSERT INTO Sales VALUES
(1, 'Mobile', '2024-05-01', 20000),
(2, 'Laptop', '2024-05-03', 40000),
(3, 'TV', '2024-05-05', 30000),
(4, 'Mobile', '2024-05-07', 25000),
(5, 'Laptop', '2024-05-09', 35000),
(6, 'TV', '2024-05-11', 15000),
(7, 'Laptop', '2024-05-15', 50000),
(8, 'TV', '2024-05-17', 27000);


WITH SalePeriods AS (
  SELECT 
    CASE
      WHEN sale_date < '2024-05-05' THEN 'Before Campaign'
      WHEN sale_date BETWEEN '2024-05-05' AND '2024-05-10' THEN 'During Campaign'
      ELSE 'After Campaign'
    END AS period,
    sale_amount
  FROM Sales
)
SELECT period, SUM(sale_amount) AS total_revenue
FROM SalePeriods
GROUP BY period;


INSERT INTO flash_sale_summary
SELECT * FROM (
  WITH SalePeriods AS (
    SELECT 
      CASE
        WHEN sale_date < '2024-05-05' THEN 'Before Campaign'
        WHEN sale_date BETWEEN '2024-05-05' AND '2024-05-10' THEN 'During Campaign'
        ELSE 'After Campaign'
    END AS period,
    sale_amount
    FROM Sales
  )
  SELECT period, SUM(sale_amount) AS total_revenue
  FROM SalePeriods
  GROUP BY period
) AS Result;

SELECT * FROM flash_sale_summary;
