-- 8. Sales Funnel Analysis

CREATE DATABASE SalesFunnelDB;
USE SalesFunnelDB;

CREATE TABLE Leads (
  lead_id INT PRIMARY KEY,
  lead_name VARCHAR(100),
  stage VARCHAR(50)
);

INSERT INTO Leads VALUES
(1, 'Anita Singh', 'Lead'),
(2, 'Ravi Mehta', 'Converted'),
(3, 'Neha Rathi', 'Repeat'),
(4, 'Kunal Verma', 'Lead'),
(5, 'Pooja Sinha', 'Converted'),
(6, 'Amit Joshi', 'Repeat'),
(7, 'Tina Sharma', 'Lead'),
(8, 'Vikram Das', 'Converted'),
(9, 'Riya Kapoor', 'Repeat'),
(10, 'Nikhil Rao', 'Lead');

WITH StageCounts AS (
  SELECT stage, COUNT(*) AS count
  FROM Leads
  GROUP BY stage
),
TotalLeads AS (
  SELECT COUNT(*) AS total FROM Leads
)
SELECT 
  s.stage,
  s.count,
  ROUND((s.count / t.total) * 100, 2) AS conversion_rate
FROM StageCounts s, TotalLeads t;

WITH Funnel AS (
  SELECT 
    stage,
    COUNT(*) AS stage_count
  FROM Leads
  GROUP BY stage
)
SELECT * FROM Funnel ORDER BY 
  FIELD(stage, 'Lead', 'Converted', 'Repeat');
