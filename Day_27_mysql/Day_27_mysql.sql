-- Section 1: Data Warehousing Concepts - Basics
CREATE DATABASE ecommerce_dw;
USE ecommerce_dw;

-- Task 3: OLTP system for online orders
CREATE TABLE online_orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    item_id INT,
    order_qty INT,
    order_datetime DATETIME,
    item_price DECIMAL(10,2),
    order_total DECIMAL(10,2),
    order_status VARCHAR(20),
    payment_type VARCHAR(20)
);

-- Task 4: OLAP table for weekly performance
CREATE TABLE weekly_performance (
    year INT,
    week INT,
    total_transactions INT,
    gross_revenue DECIMAL(12,2),
    avg_order_value DECIMAL(10,2),
    peak_order_value DECIMAL(10,2)
);

-- Task 5: OLTP insert simulation
INSERT INTO online_orders VALUES
(1001, 5001, 7001, 1, '2024-01-10 08:45:22', 129.99, 129.99, 'Shipped', 'Credit Card'),
(1002, 5002, 7002, 2, '2024-01-11 14:32:10', 59.95, 119.90, 'Processing', 'PayPal');

-- Section 1: Star Schema Design
-- Task 6: Star schema for e-commerce
CREATE TABLE dim_products (
    product_key INT PRIMARY KEY,
    product_id INT,
    product_desc VARCHAR(100),
    product_type VARCHAR(50),
    current_price DECIMAL(10,2),
    supplier VARCHAR(50)
);

CREATE TABLE dim_users (
    user_key INT PRIMARY KEY,
    user_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    user_email VARCHAR(100),
    signup_date DATE,
    loyalty_tier VARCHAR(20)
);

CREATE TABLE dim_calendar (
    date_key INT PRIMARY KEY,
    full_date DATE,
    day_of_week VARCHAR(10),
    is_weekday BOOLEAN,
    is_holiday BOOLEAN,
    week_num INT,
    month_num INT,
    quarter_num INT,
    year_num INT
);

CREATE TABLE dim_locations (
    location_key INT PRIMARY KEY,
    warehouse_id INT,
    warehouse_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    sales_territory VARCHAR(50)
);

CREATE TABLE fact_transactions (
    transaction_key INT PRIMARY KEY,
    date_key INT,
    product_key INT,
    user_key INT,
    location_key INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    FOREIGN KEY (date_key) REFERENCES dim_calendar(date_key),
    FOREIGN KEY (product_key) REFERENCES dim_products(product_key),
    FOREIGN KEY (user_key) REFERENCES dim_users(user_key),
    FOREIGN KEY (location_key) REFERENCES dim_locations(location_key)
);

-- Task 7: Sample data insertion
INSERT INTO dim_products VALUES
(1, 7001, 'Premium Wireless Earbuds', 'Audio', 129.99, 'TechGadgets Inc'),
(2, 7002, 'Organic Cotton T-Shirt', 'Apparel', 29.95, 'EcoFashion Co'),
(3, 7003, 'Stainless Steel Water Bottle', 'Accessories', 24.99, 'Outdoor Gear'),
(4, 7004, 'Smart Home Light Bulb', 'Home Automation', 19.99, 'SmartLiving'),
(5, 7005, 'Yoga Mat', 'Fitness', 39.99, 'ActiveLife');

INSERT INTO dim_users VALUES
(1, 5001, 'Alex', 'Johnson', 'alex.j@mail.com', '2022-05-15', 'Gold'),
(2, 5002, 'Sarah', 'Miller', 'sarah.m@mail.com', '2023-01-20', 'Silver'),
(3, 5003, 'James', 'Wilson', NULL, '2023-06-10', 'Bronze'),
(4, 5004, 'Emma', 'Davis', 'emma.d@mail.com', '2023-11-05', 'Gold'),
(5, 5005, 'Daniel', 'Brown', 'daniel.b@mail.com', '2024-01-02', 'New');

INSERT INTO dim_calendar VALUES
(1, '2024-01-08', 'Monday', TRUE, FALSE, 2, 1, 1, 2024),
(2, '2024-01-09', 'Tuesday', TRUE, FALSE, 2, 1, 1, 2024),
(3, '2024-01-10', 'Wednesday', TRUE, FALSE, 2, 1, 1, 2024),
(4, '2024-01-11', 'Thursday', TRUE, FALSE, 2, 1, 1, 2024),
(5, '2024-01-12', 'Friday', TRUE, FALSE, 2, 1, 1, 2024),
(6, '2024-01-13', 'Saturday', FALSE, FALSE, 2, 1, 1, 2024);

INSERT INTO dim_locations VALUES
(1, 100, 'East Coast Hub', 'New York', 'NY', 'USA', 'Northeast'),
(2, 200, 'West Coast Center', 'Los Angeles', 'CA', 'USA', 'Pacific'),
(3, 300, 'Central Warehouse', 'Chicago', 'IL', 'USA', 'Midwest'),
(4, 400, 'Southern Depot', 'Dallas', 'TX', 'USA', 'South'),
(5, 500, 'Northwest Facility', 'Seattle', 'WA', 'USA', 'Northwest');

INSERT INTO fact_transactions VALUES
(1, 3, 1, 1, 1, 1, 129.99, 129.99, 0),
(2, 4, 2, 2, 2, 2, 29.95, 59.90, 5.00),
(3, 4, 3, 3, 3, 1, 24.99, 24.99, 0),
(4, 5, 4, 1, 1, 3, 19.99, 59.97, 0),
(5, 5, 5, 4, 4, 1, 39.99, 39.99, 0),
(6, 6, 1, 5, 5, 1, 129.99, 129.99, 10.00),
(7, 4, 2, 2, 2, 1, 29.95, 29.95, 0),
(8, 5, 3, 1, 1, 2, 24.99, 49.98, 0),
(9, 5, 1, 4, 4, 1, 129.99, 129.99, 0),
(10, 6, 4, 5, 5, 1, 19.99, 19.99, 0);

-- Task 8: Revenue by product type
SELECT 
    p.product_type,
    SUM(f.total_amount) AS total_revenue
FROM 
    fact_transactions f
JOIN 
    dim_products p ON f.product_key = p.product_key
GROUP BY 
    p.product_type
ORDER BY 
    total_revenue DESC;

-- Task 9: Sales by sales territory
SELECT 
    l.sales_territory,
    SUM(f.total_amount) AS total_sales,
    COUNT(*) AS transaction_count
FROM 
    fact_transactions f
JOIN 
    dim_locations l ON f.location_key = l.location_key
GROUP BY 
    l.sales_territory
ORDER BY 
    total_sales DESC;

-- Task 10: Full dimensional join
SELECT 
    f.transaction_key,
    c.full_date,
    p.product_desc,
    p.product_type,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    l.warehouse_name,
    l.sales_territory,
    f.quantity,
    f.unit_price,
    f.total_amount
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
JOIN 
    dim_products p ON f.product_key = p.product_key
JOIN 
    dim_users u ON f.user_key = u.user_key
JOIN 
    dim_locations l ON f.location_key = l.location_key;

-- Section 1: Snowflake Schema
-- Task 11: Normalize product type
CREATE TABLE dim_product_types (
    type_key INT PRIMARY KEY,
    type_name VARCHAR(50),
    category VARCHAR(50),
    margin_target DECIMAL(5,2)
);

-- Task 12: Snowflake data
INSERT INTO dim_product_types VALUES
(1, 'Audio', 'Electronics', 30.00),
(2, 'Apparel', 'Fashion', 40.00),
(3, 'Accessories', 'Lifestyle', 35.00),
(4, 'Home Automation', 'Electronics', 25.00),
(5, 'Fitness', 'Sports', 45.00);

ALTER TABLE dim_products
ADD COLUMN type_key INT,
ADD FOREIGN KEY (type_key) REFERENCES dim_product_types(type_key);

UPDATE dim_products SET type_key = 1 WHERE product_type = 'Audio';
UPDATE dim_products SET type_key = 2 WHERE product_type = 'Apparel';
UPDATE dim_products SET type_key = 3 WHERE product_type = 'Accessories';
UPDATE dim_products SET type_key = 4 WHERE product_type = 'Home Automation';
UPDATE dim_products SET type_key = 5 WHERE product_type = 'Fitness';

-- Task 13: Revenue by product category (snowflake)
SELECT 
    pt.category,
    SUM(ft.total_amount) AS total_revenue
FROM 
    fact_transactions ft
JOIN 
    dim_products p ON ft.product_key = p.product_key
JOIN 
    dim_product_types pt ON p.type_key = pt.type_key
GROUP BY 
    pt.category
ORDER BY 
    total_revenue DESC;

-- Task 14: Performance comparison
EXPLAIN ANALYZE SELECT p.product_type, SUM(f.total_amount) FROM fact_transactions f JOIN dim_products p ON f.product_key = p.product_key GROUP BY p.product_type;
EXPLAIN ANALYZE SELECT pt.category, SUM(f.total_amount) FROM fact_transactions f JOIN dim_products p ON f.product_key = p.product_key JOIN dim_product_types pt ON p.type_key = pt.type_key GROUP BY pt.category;

-- Task 15: Transactions per user location
SELECT 
    u.city,
    u.state,
    COUNT(*) AS transaction_count
FROM 
    fact_transactions f
JOIN 
    dim_users u ON f.user_key = u.user_key
GROUP BY 
    u.city, u.state
ORDER BY 
    transaction_count DESC;

-- Section 2: Data Aggregation and Reporting
-- Task 16: Weekly sales aggregation
SELECT 
    c.year_num,
    c.week_num,
    SUM(f.total_amount) AS weekly_sales,
    COUNT(*) AS transaction_count
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    c.year_num, c.week_num
ORDER BY 
    c.year_num, c.week_num;

-- Task 17: Filter high-value weeks
SELECT 
    c.year_num,
    c.week_num,
    SUM(f.total_amount) AS weekly_sales
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    c.year_num, c.week_num
HAVING 
    SUM(f.total_amount) > 500.00
ORDER BY 
    c.year_num, c.week_num;

-- Task 18: Popular products report
SELECT 
    p.product_desc,
    COUNT(*) AS order_count,
    SUM(f.quantity) AS total_units
FROM 
    fact_transactions f
JOIN 
    dim_products p ON f.product_key = p.product_key
GROUP BY 
    p.product_desc
ORDER BY 
    order_count DESC;

-- Task 19: Customer spending patterns
SELECT 
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    AVG(f.total_amount) AS avg_spend,
    COUNT(*) AS order_count
FROM 
    fact_transactions f
JOIN 
    dim_users u ON f.user_key = u.user_key
GROUP BY 
    customer_name
ORDER BY 
    avg_spend DESC;

-- Task 20: Product category metrics
SELECT 
    p.product_type,
    MAX(f.total_amount) AS max_order,
    MIN(f.total_amount) AS min_order,
    AVG(f.total_amount) AS avg_order,
    COUNT(*) AS order_count
FROM 
    fact_transactions f
JOIN 
    dim_products p ON f.product_key = p.product_key
GROUP BY 
    p.product_type
ORDER BY 
    order_count DESC;

-- Section 2: Business Reporting
-- Task 21: Weekly performance report
SELECT 
    c.year_num,
    c.week_num,
    COUNT(*) AS transaction_count,
    SUM(f.total_amount) AS gross_revenue,
    SUM(f.quantity) AS total_units,
    AVG(f.total_amount) AS avg_order_value
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    c.year_num, c.week_num
ORDER BY 
    c.year_num, c.week_num;

-- Task 22: Top spending customers
SELECT 
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    SUM(f.total_amount) AS total_spend,
    COUNT(*) AS order_count
FROM 
    fact_transactions f
JOIN 
    dim_users u ON f.user_key = u.user_key
GROUP BY 
    customer_name
ORDER BY 
    total_spend DESC
LIMIT 5;

-- Task 23: Revenue trend analysis
WITH weekly_revenue AS (
    SELECT 
        c.year_num,
        c.week_num,
        SUM(f.total_amount) AS revenue
    FROM 
        fact_transactions f
    JOIN 
        dim_calendar c ON f.date_key = c.date_key
    GROUP BY 
        c.year_num, c.week_num
)
SELECT 
    year_num,
    week_num,
    revenue,
    LAG(revenue) OVER (ORDER BY year_num, week_num) AS prev_week_revenue,
    revenue - LAG(revenue) OVER (ORDER BY year_num, week_num) AS week_over_week_change,
    CASE 
        WHEN revenue < LAG(revenue) OVER (ORDER BY year_num, week_num) THEN 'Decline'
        WHEN revenue > LAG(revenue) OVER (ORDER BY year_num, week_num) THEN 'Growth'
        ELSE 'No Change'
    END AS trend
FROM 
    weekly_revenue
ORDER BY 
    year_num, week_num;

-- Task 24: Customer retention
SELECT 
    c.year_num,
    c.week_num,
    COUNT(DISTINCT f.user_key) AS active_customers
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    c.year_num, c.week_num
ORDER BY 
    c.year_num, c.week_num;

-- Task 25: Seasonal product trends
SELECT 
    c.week_num,
    p.product_type,
    SUM(f.total_amount) AS weekly_sales,
    COUNT(*) AS order_count
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
JOIN 
    dim_products p ON f.product_key = p.product_key
GROUP BY 
    c.week_num, p.product_type
ORDER BY 
    c.week_num, weekly_sales DESC;

-- Section 3: ETL Processes
-- Task 26: Extract active users
CREATE TABLE etl_active_users AS
SELECT * FROM dim_users WHERE user_email IS NOT NULL;

-- Task 27: Extract recent transactions
CREATE TABLE etl_recent_transactions AS
SELECT f.*, c.full_date
FROM fact_transactions f
JOIN dim_calendar c ON f.date_key = c.date_key
WHERE c.full_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 MONTH);

-- Task 29: Extract VIP customers
CREATE TABLE etl_vip_customers AS
SELECT 
    u.user_key,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    SUM(f.total_amount) AS lifetime_value
FROM 
    fact_transactions f
JOIN 
    dim_users u ON f.user_key = u.user_key
GROUP BY 
    u.user_key, customer_name
HAVING 
    SUM(f.total_amount) > 300.00
ORDER BY 
    lifetime_value DESC;

-- Task 30: Transform user names
UPDATE dim_users
SET first_name = UPPER(first_name),
    last_name = UPPER(last_name);

-- Task 31: Handle null emails
UPDATE dim_users
SET user_email = 'no-email@ecommerce.com'
WHERE user_email IS NULL;

-- Task 32: Add full name column
ALTER TABLE dim_users
ADD COLUMN full_name VARCHAR(101);

UPDATE dim_users
SET full_name = CONCAT(first_name, ' ', last_name);

-- Task 33: Standardize product types
UPDATE dim_products
SET product_type = LOWER(product_type);

-- Task 34: Calculate net amount
ALTER TABLE fact_transactions
ADD COLUMN net_amount DECIMAL(10,2);

UPDATE fact_transactions
SET net_amount = total_amount - discount_amount;

-- Section 3: Load Phase
-- Task 35: Create customer summary table
CREATE TABLE dw_customer_summary (
    summary_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    customer_name VARCHAR(101),
    lifetime_value DECIMAL(12,2),
    avg_order_value DECIMAL(10,2),
    order_count INT,
    last_order_date DATE,
    etl_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Task 36: Load customer data
INSERT INTO dw_customer_summary (user_id, customer_name, lifetime_value, avg_order_value, order_count, last_order_date)
SELECT 
    u.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    SUM(f.total_amount) AS lifetime_value,
    AVG(f.total_amount) AS avg_order_value,
    COUNT(*) AS order_count,
    MAX(c.full_date) AS last_order_date
FROM 
    fact_transactions f
JOIN 
    dim_users u ON f.user_key = u.user_key
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    u.user_id, customer_name;

-- Task 37: Create product performance table
CREATE TABLE dw_product_performance (
    year INT,
    week INT,
    product_id INT,
    product_desc VARCHAR(100),
    product_type VARCHAR(50),
    total_sales DECIMAL(12,2),
    total_units INT,
    etl_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (year, week, product_id)
);

-- Task 38: ETL simulation script
DELIMITER //
CREATE PROCEDURE run_etl_pipeline()
BEGIN
    -- Extraction
    TRUNCATE TABLE etl_active_users;
    INSERT INTO etl_active_users SELECT * FROM dim_users WHERE user_email IS NOT NULL;
    
    TRUNCATE TABLE etl_recent_transactions;
    INSERT INTO etl_recent_transactions 
    SELECT f.*, c.full_date FROM fact_transactions f JOIN dim_calendar c ON f.date_key = c.date_key 
    WHERE c.full_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 MONTH);
    
    -- Transformation
    UPDATE dim_users SET user_email = 'no-email@ecommerce.com' WHERE user_email IS NULL;
    UPDATE dim_products SET product_type = LOWER(product_type);
    
    -- Loading
    TRUNCATE TABLE dw_customer_summary;
    INSERT INTO dw_customer_summary (user_id, customer_name, lifetime_value, avg_order_value, order_count, last_order_date)
    SELECT u.user_id, CONCAT(u.first_name, ' ', u.last_name), SUM(f.total_amount), AVG(f.total_amount), COUNT(*), MAX(c.full_date)
    FROM fact_transactions f JOIN dim_users u ON f.user_key = u.user_key JOIN dim_calendar c ON f.date_key = c.date_key
    GROUP BY u.user_id, CONCAT(u.first_name, ' ', u.last_name);
    
    -- Log completion
    INSERT INTO etl_log (process_name, status, records_processed, start_time, end_time)
    VALUES ('Full ETL Pipeline', 'Success', (SELECT COUNT(*) FROM dw_customer_summary), NOW(), NOW());
END //
DELIMITER ;

-- Task 39: ETL logging
CREATE TABLE etl_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    process_name VARCHAR(100),
    status VARCHAR(20),
    records_processed INT,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    error_message TEXT
);

INSERT INTO etl_log (process_name, status, records_processed, start_time, end_time)
VALUES 
('User Extraction', 'Success', (SELECT COUNT(*) FROM etl_active_users), NOW(), NOW()),
('Transaction Extraction', 'Success', (SELECT COUNT(*) FROM etl_recent_transactions), NOW(), NOW()),
('Data Transformation', 'Success', (SELECT COUNT(*) FROM dim_users), NOW(), NOW()),
('Customer Summary Load', 'Success', (SELECT COUNT(*) FROM dw_customer_summary), NOW(), NOW());

-- Section 4: OLAP Queries
-- Task 40: Monthly grouping
SELECT 
    EXTRACT(YEAR FROM c.full_date) AS year,
    EXTRACT(MONTH FROM c.full_date) AS month,
    SUM(f.total_amount) AS monthly_revenue
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    EXTRACT(YEAR FROM c.full_date), EXTRACT(MONTH FROM c.full_date)
ORDER BY 
    year, month;

-- Task 41: Quarterly performance
SELECT 
    c.year_num,
    c.quarter_num,
    SUM(f.total_amount) AS quarterly_revenue,
    COUNT(*) AS transaction_count
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    c.year_num, c.quarter_num
ORDER BY 
    c.year_num, c.quarter_num;

-- Task 42: Average order size
SELECT 
    p.product_desc,
    AVG(f.quantity) AS avg_order_quantity,
    AVG(f.total_amount) AS avg_order_value
FROM 
    fact_transactions f
JOIN 
    dim_products p ON f.product_key = p.product_key
GROUP BY 
    p.product_desc
ORDER BY 
    avg_order_value DESC;

-- Task 43: Time series analysis
SELECT 
    EXTRACT(YEAR FROM c.full_date) AS year,
    EXTRACT(WEEK FROM c.full_date) AS week,
    SUM(f.total_amount) AS weekly_revenue,
    SUM(SUM(f.total_amount)) OVER (PARTITION BY EXTRACT(YEAR FROM c.full_date) ORDER BY EXTRACT(WEEK FROM c.full_date)) AS running_annual_total
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    EXTRACT(YEAR FROM c.full_date), EXTRACT(WEEK FROM c.full_date)
ORDER BY 
    year, week;

-- Task 44: Week-over-week comparison
WITH weekly_revenue AS (
    SELECT 
        EXTRACT(YEAR FROM c.full_date) AS year,
        EXTRACT(WEEK FROM c.full_date) AS week,
        SUM(f.total_amount) AS revenue
    FROM 
        fact_transactions f
    JOIN 
        dim_calendar c ON f.date_key = c.date_key
    GROUP BY 
        EXTRACT(YEAR FROM c.full_date), EXTRACT(WEEK FROM c.full_date)
)
SELECT 
    year,
    week,
    revenue,
    LAG(revenue) OVER (ORDER BY year, week) AS previous_week_revenue,
    revenue - LAG(revenue) OVER (ORDER BY year, week) AS week_over_week_change,
    (revenue - LAG(revenue) OVER (ORDER BY year, week)) / LAG(revenue) OVER (ORDER BY year, week) * 100 AS percentage_change
FROM 
    weekly_revenue
ORDER BY 
    year, week;

-- Section 5: Advanced BI
-- Task 45: Executive dashboard
CREATE VIEW executive_dashboard AS
WITH weekly_metrics AS (
    SELECT 
        EXTRACT(YEAR FROM c.full_date) AS year,
        EXTRACT(WEEK FROM c.full_date) AS week,
        SUM(f.total_amount) AS weekly_revenue
    FROM 
        fact_transactions f
    JOIN 
        dim_calendar c ON f.date_key = c.date_key
    GROUP BY 
        EXTRACT(YEAR FROM c.full_date), EXTRACT(WEEK FROM c.full_date)
),
top_products AS (
    SELECT 
        p.product_desc,
        SUM(f.total_amount) AS product_revenue
    FROM 
        fact_transactions f
    JOIN 
        dim_products p ON f.product_key = p.product_key
    GROUP BY 
        p.product_desc
    ORDER BY 
        product_revenue DESC
    LIMIT 3
),
top_territories AS (
    SELECT 
        l.sales_territory,
        SUM(f.total_amount) AS territory_revenue
    FROM 
        fact_transactions f
    JOIN 
        dim_locations l ON f.location_key = l.location_key
    GROUP BY 
        l.sales_territory
    ORDER BY 
        territory_revenue DESC
    LIMIT 1
)
SELECT 
    (SELECT MAX(weekly_revenue) FROM weekly_metrics) AS current_week_revenue,
    (SELECT product_desc FROM top_products LIMIT 1) AS top_product,
    (SELECT sales_territory FROM top_territories) AS top_territory,
    (SELECT COUNT(DISTINCT user_key) FROM fact_transactions) AS total_customers,
    (SELECT SUM(total_amount) FROM fact_transactions) AS ytd_revenue;

-- Task 46: Materialized view
CREATE TABLE mv_product_category_performance AS
SELECT 
    p.product_type,
    c.quarter_num,
    c.year_num,
    SUM(f.total_amount) AS total_revenue,
    SUM(f.quantity) AS total_units,
    COUNT(*) AS transaction_count
FROM 
    fact_transactions f
JOIN 
    dim_products p ON f.product_key = p.product_key
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    p.product_type, c.quarter_num, c.year_num;

-- Task 47: Rolling average
SELECT 
    c.year_num,
    c.week_num,
    SUM(f.total_amount) AS weekly_revenue,
    AVG(SUM(f.total_amount)) OVER (ORDER BY c.year_num, c.week_num ROWS BETWEEN 3 PRECEDING AND CURRENT ROW) AS rolling_4week_avg
FROM 
    fact_transactions f
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    c.year_num, c.week_num
ORDER BY 
    c.year_num, c.week_num;

-- Task 48: Churn analysis
SELECT 
    u.user_key,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    MAX(c.full_date) AS last_purchase_date,
    DATEDIFF(CURRENT_DATE(), MAX(c.full_date)) AS days_since_last_purchase,
    CASE 
        WHEN DATEDIFF(CURRENT_DATE(), MAX(c.full_date)) > 60 THEN 'Churned'
        ELSE 'Active'
    END AS customer_status
FROM 
    fact_transactions f
JOIN 
    dim_users u ON f.user_key = u.user_key
JOIN 
    dim_calendar c ON f.date_key = c.date_key
GROUP BY 
    u.user_key, customer_name
ORDER BY 
    days_since_last_purchase DESC;

-- Task 49: Consistent performers
WITH weekly_product_rank AS (
    SELECT 
        c.year_num,
        c.week_num,
        p.product_type,
        SUM(f.total_amount) AS type_revenue,
        RANK() OVER (PARTITION BY c.year_num, c.week_num ORDER BY SUM(f.total_amount) DESC) AS revenue_rank
    FROM 
        fact_transactions f
    JOIN 
        dim_products p ON f.product_key = p.product_key
    JOIN 
        dim_calendar c ON f.date_key = c.date_key
    GROUP BY 
        c.year_num, c.week_num, p.product_type
)
SELECT 
    product_type,
    COUNT(*) AS weeks_in_top3,
    SUM(CASE WHEN revenue_rank <= 3 THEN 1 ELSE 0 END) AS weeks_in_top3
FROM 
    weekly_product_rank
GROUP BY 
    product_type
ORDER BY 
    weeks_in_top3 DESC
LIMIT 5;

-- Task 50: Query optimization
CREATE INDEX idx_fact_transactions_product ON fact_transactions(product_key);
CREATE INDEX idx_fact_transactions_date ON fact_transactions(date_key);
CREATE INDEX idx_dim_products_type ON dim_products(product_type);

EXPLAIN 
SELECT 
    p.product_type,
    c.quarter_num,
    SUM(f.total_amount) AS total_revenue
FROM 
    fact_transactions f
JOIN 
    dim_products p ON f.product_key = p.product_key
JOIN 
    dim_calendar c ON f.date_key = c.date_key
WHERE 
    p.product_type = 'Audio'
GROUP BY 
    p.product_type, c.quarter_num
ORDER BY 
    c.quarter_num;