-- Experiment 5: PL/SQL with Exception Handlers
-- Refactored to use 'students' table

USE lab_db;

DELIMITER //

-- Procedure to safely update enrollment date with exception handling
CREATE PROCEDURE UpdateEnrollmentDate(
    IN p_student_id INT,
    IN p_new_date DATE
)
BEGIN
    DECLARE v_count INT;

    -- Custom Exception logic for invalid ID
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error: A database error occurred during the update.' AS Message;
    END;

    -- Check if student exists
    SELECT COUNT(*) INTO v_count FROM students WHERE student_id = p_student_id;

    IF v_count = 0 THEN
        SELECT CONCAT('Error: Student ID ', p_student_id, ' not found.') AS Message;
    ELSE
        UPDATE students SET enrollment_date = p_new_date WHERE student_id = p_student_id;
        SELECT 'Success: Enrollment date updated.' AS Message;
    END IF;

END //

DELIMITER ;

-- Test
+CALL UpdateEnrollmentDate(1, '2023-10-01');
CALL UpdateEnrollmentDate(999, '2023-10-01');
