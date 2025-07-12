-- 16. Seasonal Demand Forecasting Prep

CREATE DATABASE SeasonalDemandDB;
USE SeasonalDemandDB;

CREATE TABLE ProductSales (
  sale_id INT PRIMARY KEY,
  product_id INT,
  product_name VARCHAR(100),
  sale_month INT,
  sale_year INT,
  quantity_sold INT
);

CREATE TABLE trending_products (
  product_id INT,
  product_name VARCHAR(100),
  month_diff INT,
  trend_status VARCHAR(50)
);

INSERT INTO ProductSales VALUES
(1, 101, 'AC', 4, 2024, 150),
(2, 101, 'AC', 5, 2024, 180),
(3, 101, 'AC', 6, 2024, 220),
(4, 102, 'Heater', 4, 2024, 60),
(5, 102, 'Heater', 5, 2024, 50),
(6, 102, 'Heater', 6, 2024, 30),
(7, 103, 'Fan', 4, 2024, 100),
(8, 103, 'Fan', 5, 2024, 120),
(9, 103, 'Fan', 6, 2024, 160);

WITH MonthlyChanges AS (
  SELECT 
    product_id,
    product_name,
    sale_month,
    quantity_sold,
    LAG(quantity_sold) OVER (
      PARTITION BY product_id 
      ORDER BY sale_month
    ) AS prev_month_qty
  FROM ProductSales
),
MonthlyDiffs AS (
  SELECT 
    product_id,
    product_name,
    (quantity_sold - IFNULL(prev_month_qty, 0)) AS month_diff,
    CASE 
      WHEN quantity_sold - IFNULL(prev_month_qty, 0) > 0 THEN 'Increasing'
      WHEN quantity_sold - IFNULL(prev_month_qty, 0) < 0 THEN 'Decreasing'
      ELSE 'Stable'
    END AS trend_status
  FROM MonthlyChanges
  WHERE prev_month_qty IS NOT NULL
)
SELECT * FROM MonthlyDiffs;

INSERT INTO trending_products
SELECT * FROM (
  WITH MonthlyChanges AS (
    SELECT 
      product_id,
      product_name,
      sale_month,
      quantity_sold,
      LAG(quantity_sold) OVER (
        PARTITION BY product_id 
        ORDER BY sale_month
      ) AS prev_month_qty
    FROM ProductSales
  ),
  MonthlyDiffs AS (
    SELECT 
      product_id,
      product_name,
      (quantity_sold - IFNULL(prev_month_qty, 0)) AS month_diff,
      CASE 
        WHEN quantity_sold - IFNULL(prev_month_qty, 0) > 0 THEN 'Increasing'
        WHEN quantity_sold - IFNULL(prev_month_qty, 0) < 0 THEN 'Decreasing'
        ELSE 'Stable'
    END AS trend_status
    FROM MonthlyChanges
    WHERE prev_month_qty IS NOT NULL
  )
  SELECT * FROM MonthlyDiffs
) AS TempResult;

SELECT * FROM trending_products;