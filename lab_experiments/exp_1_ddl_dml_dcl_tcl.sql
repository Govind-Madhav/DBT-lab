CREATE DATABASE IF NOT EXISTS lab_db;
USE lab_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    course VARCHAR(100),
    enrollment_date DATE
);

ALTER TABLE students ADD email VARCHAR(100);

ALTER TABLE students MODIFY email VARCHAR(150);

INSERT INTO students (first_name, last_name, course, enrollment_date, email) 
VALUES 
('Govind', 'Madhav', 'Computer Science', '2023-09-01', 'govind@lab.edu'),
('Ayush', 'Kumar', 'Information Technology', '2023-09-05', 'ayush@lab.edu'),
('Siddharth', 'Kumar', 'Computer Science', '2023-09-10', 'siddharth@lab.edu');

SELECT * FROM students;
SELECT first_name, last_name, course FROM students WHERE course = 'Computer Science';

UPDATE students 
SET course = 'Software Engineering' 
WHERE student_id = 2;

DELETE FROM students WHERE student_id = 3;
START TRANSACTION;

INSERT INTO students (first_name, last_name, course, enrollment_date, email) 
VALUES ('Priya', 'Sharma', 'Data Science', '2023-09-15', 'priya@lab.edu');

SAVEPOINT step1;

UPDATE students SET course = 'Analytics' WHERE first_name = 'Priya';

ROLLBACK TO step1;

COMMIT;

SELECT * FROM students;
