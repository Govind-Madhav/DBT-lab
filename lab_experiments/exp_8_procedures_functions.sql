-- Experiment 8: Stored Procedures and Functions

USE lab_db;

-- 1. Stored Procedure: Update student course by ID
DELIMITER //

CREATE PROCEDURE UpdateStudentCourse(
    IN p_student_id INT,
    IN p_new_course VARCHAR(100)
)
BEGIN
    UPDATE students 
    SET course = p_new_course 
    WHERE student_id = p_student_id;
    
    SELECT CONCAT('Updated student ', p_student_id, ' to course ', p_new_course) AS Status;
END //

DELIMITER ;

-- 2. Stored Function: Get total count of students in a specific course
DELIMITER //

CREATE FUNCTION GetCourseStudentCount(p_course_name VARCHAR(100)) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE student_count INT;
    SELECT COUNT(*) INTO student_count 
    FROM students 
    WHERE course = p_course_name;
    RETURN student_count;
END //

DELIMITER ;

-- Testing the Procedure
CALL UpdateStudentCourse(1, 'Cloud Computing');

-- Testing the Function
SELECT GetCourseStudentCount('Computer Science') AS CS_Students;
