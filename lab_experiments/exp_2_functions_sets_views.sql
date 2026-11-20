USE lab_db;

CREATE TABLE employee_salaries (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE
);

INSERT INTO employee_salaries VALUES
(1, 'Govind Madhav', 'HR', 60000.00, '2020-01-15'),
(2, 'Ayush Kumar', 'IT', 85000.00, '2019-06-20'),
(3, 'Siddharth Singh', 'IT', 55000.00, '2022-03-10'),
(4, 'Priya Sharma', 'HR', 45000.00, '2021-11-05');

SELECT 
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary_cost,
    AVG(salary) AS average_salary,
    MIN(salary) AS lowest_salary,
    MAX(salary) AS highest_salary
FROM employee_salaries;

SELECT 
    emp_name,
    UPPER(emp_name) AS upper_name,
    LOWER(emp_name) AS lower_name,
    CONCAT(emp_name, ' - ', department) AS name_and_dept,
    LENGTH(emp_name) AS name_length
FROM employee_salaries;

SELECT 
    emp_name,
    hire_date,
    YEAR(hire_date) AS hire_year,
    MONTH(hire_date) AS hire_month,
    DATEDIFF(CURDATE(), hire_date) AS days_employed
FROM employee_salaries;

SELECT 
    salary,
    ROUND(salary / 3, 2) AS third_of_salary_rounded,
    CEIL(salary / 3) AS third_of_salary_ceil,
    FLOOR(salary / 3) AS third_of_salary_floor
FROM employee_salaries;

CREATE TABLE contract_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);

INSERT INTO contract_employees VALUES
(2, 'Ayush Kumar', 'IT'),
(5, 'Neha Gupta', 'IT'),
(6, 'Rahul Verma', 'Marketing');

SELECT emp_name, department FROM employee_salaries
UNION
SELECT emp_name, department FROM contract_employees;

SELECT emp_name, department FROM employee_salaries
UNION ALL
SELECT emp_name, department FROM contract_employees;

SELECT e.emp_name, e.department 
FROM employee_salaries e
INNER JOIN contract_employees c ON e.emp_name = c.emp_name AND e.department = c.department;

SELECT e.emp_name, e.department 
FROM employee_salaries e
LEFT JOIN contract_employees c ON e.emp_name = c.emp_name AND e.department = c.department
WHERE c.emp_name IS NULL;

CREATE VIEW it_department_view AS
SELECT emp_id, emp_name, salary
FROM employee_salaries
WHERE department = 'IT';

SELECT * FROM it_department_view;

CREATE VIEW employee_summary_view AS
SELECT 
    emp_name, 
    department,
    CASE 
        WHEN salary >= 80000 THEN 'High'
        WHEN salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_bracket
FROM employee_salaries;

SELECT * FROM employee_summary_view;

