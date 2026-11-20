USE lab_db;

-- Using the 'students' table for Nested Queries
-- 1. Find students who are in the same course as student_id = 1
SELECT first_name, last_name 
FROM students 
WHERE course = (SELECT course FROM students WHERE student_id = 1);

-- 2. Find students who are in courses that have more than 1 student
SELECT first_name, last_name, course 
FROM students 
WHERE course IN (
    SELECT course 
    FROM students 
    GROUP BY course 
    HAVING COUNT(*) > 1
);


SELECT emp_name, salary
FROM emp
WHERE dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'IT');

SELECT dept_name
FROM departments
WHERE dept_id = (
    SELECT dept_id
    FROM emp
    GROUP BY dept_id
    ORDER BY AVG(salary) DESC
    LIMIT 1
);

SELECT emp_name, dept_id
FROM emp
WHERE dept_id IN (SELECT dept_id FROM departments WHERE dept_name LIKE '%S%');

SELECT emp_name, salary
FROM emp
WHERE salary > ANY (SELECT salary FROM emp WHERE emp_id IN (2, 5));

SELECT emp_name, salary
FROM emp
WHERE salary > ALL (SELECT salary FROM emp WHERE emp_id IN (1, 3));

SELECT e1.emp_name, e1.salary, e1.dept_id
FROM emp e1
WHERE e1.salary > (
    SELECT AVG(e2.salary)
    FROM emp e2
    WHERE e2.dept_id = e1.dept_id
);

SELECT d.dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM emp e
    WHERE e.dept_id = d.dept_id
);

SELECT d.dept_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM emp e
    WHERE e.dept_id = d.dept_id
);

SELECT AVG(avg_dept_salary)
FROM (
    SELECT AVG(salary) AS avg_dept_salary
    FROM emp
    GROUP BY dept_id
) AS dept_averages;
