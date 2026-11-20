USE lab_db;

-- We use the 'students' table and a new 'departments' table for Joins
CREATE TABLE IF NOT EXISTS departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

-- Add dept_id to students to relate them
ALTER TABLE students ADD COLUMN dept_id INT;

INSERT INTO departments VALUES (1, 'Computer Science'), (2, 'Information Technology');

-- Update students with dept_id
UPDATE students SET dept_id = 1 WHERE course = 'Computer Science';
UPDATE students SET dept_id = 2 WHERE course = 'Information Technology';

-- Inner Join
SELECT s.first_name, s.last_name, d.dept_name 
FROM students s 
INNER JOIN departments d ON s.dept_id = d.dept_id;

-- Left Join
SELECT s.first_name, d.dept_name 
FROM students s 
LEFT JOIN departments d ON s.dept_id = d.dept_id;

LEFT JOIN depts d ON e.dept_id = d.dept_id
UNION
SELECT e.emp_id, e.emp_name, d.dept_name
FROM emps e
RIGHT JOIN depts d ON e.dept_id = d.dept_id;

SELECT 
    e.emp_name, 
    d.dept_name
FROM emps e
CROSS JOIN depts d;

CREATE TABLE managers_and_emps (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO managers_and_emps VALUES
(1, 'Big Boss', NULL),
(2, 'Regional Manager', 1),
(3, 'Sales Lead', 2),
(4, 'Sales Rep', 3);

SELECT 
    e1.name AS Employee,
    e2.name AS Manager
FROM managers_and_emps e1
LEFT JOIN managers_and_emps e2 ON e1.manager_id = e2.emp_id;
