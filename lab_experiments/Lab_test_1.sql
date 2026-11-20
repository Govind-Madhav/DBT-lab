USE lab_db;
CREATE TABLE student (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50),
    courseID INT,
    course_name VARCHAR(50),
    programme VARCHAR(50)
);

CREATE TABLE marks (
    roll_no INT,
    courseID INT,
    course_name VARCHAR(50),
    marks INT
);

SELECT s.roll_no, s.name, s.programme,s.course_name, m.marks
FROM student s
INNER JOIN marks m
ON s.roll_no = m.roll_no;

SELECT s.roll_no, s.name, s.course_name, m.marks
FROM student s
LEFT JOIN marks m
ON s.roll_no = m.roll_no;

SELECT s.roll_no, s.name, s.course_name, m.marks
FROM student s
FULL OUTER JOIN marks m
ON s.roll_no = m.roll_no;
DELIMITER //

DELIMITER $$

factorial_procCREATE PROCEDURE factorial_proc(IN num INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE fact BIGINT DEFAULT 1;

    IF num < 0 THEN
        SELECT 'Factorial not defined for negative numbers' AS result;
    ELSE
        WHILE i <= num DO
            SET fact = fact * i;
            SET i = i + 1;
        END WHILE;

        SELECT fact AS factorial;
    END IF;
END$$

DELIMITER ;