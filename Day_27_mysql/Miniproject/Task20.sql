-- 20. Project Task Dependency Tracker

CREATE DATABASE TaskDependencyDB;
USE TaskDependencyDB;

CREATE TABLE Tasks (
  task_id INT PRIMARY KEY,
  task_name VARCHAR(100),
  depends_on_task_id INT,
  FOREIGN KEY (depends_on_task_id) REFERENCES Tasks(task_id)
);

CREATE TABLE TaskHierarchy (
  task_id INT,
  task_name VARCHAR(100),
  depends_on_task_id INT,
  level INT,
  path VARCHAR(255)
);

INSERT INTO Tasks VALUES
(1, 'Design UI', NULL),
(2, 'Develop Backend', 1),
(3, 'Integrate Modules', 2),
(4, 'Testing', 3),
(5, 'Deployment', 4);

WITH RECURSIVE TaskTree AS (
  SELECT 
    task_id,
    task_name,
    depends_on_task_id,
    1 AS level,
    CAST(task_name AS CHAR(255)) AS path
  FROM Tasks
  WHERE depends_on_task_id IS NULL

  UNION ALL

  SELECT 
    t.task_id,
    t.task_name,
    t.depends_on_task_id,
    tt.level + 1,
    CONCAT(tt.path, ' → ', t.task_name)
  FROM Tasks t
  JOIN TaskTree tt ON t.depends_on_task_id = tt.task_id
)
SELECT * FROM TaskTree;

INSERT INTO TaskHierarchy
SELECT * FROM (
  WITH RECURSIVE TaskTree AS (
    SELECT 
      task_id,
      task_name,
      depends_on_task_id,
      1 AS level,
      CAST(task_name AS CHAR(255)) AS path
    FROM Tasks
    WHERE depends_on_task_id IS NULL

    UNION ALL

    SELECT 
      t.task_id,
      t.task_name,
      t.depends_on_task_id,
      tt.level + 1,
      CONCAT(tt.path, ' → ', t.task_name)
    FROM Tasks t
    JOIN TaskTree tt ON t.depends_on_task_id = tt.task_id
  )
  SELECT * FROM TaskTree
) AS DerivedTree;

SELECT * FROM TaskHierarchy;


