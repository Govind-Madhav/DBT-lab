-- Experiment 7: Cursors
-- Refactored to use 'students' table

USE lab_db;

-- Table to store processed messages
CREATE TABLE IF NOT EXISTS student_notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE PROCEDURE notify_students_by_course(IN p_course VARCHAR(100))
BEGIN
    DECLARE v_id INT;
    DECLARE v_fname VARCHAR(50);
    DECLARE done INT DEFAULT FALSE;

    -- Cursor to fetch students from a specific course
    DECLARE student_cursor CURSOR FOR 
        SELECT student_id, first_name FROM students WHERE course = p_course;

    -- Handler for cursor end
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN student_cursor;

    read_loop: LOOP
        FETCH student_cursor INTO v_id, v_fname;

        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Process: Log a notification for each student
        INSERT INTO student_notifications (student_id, message)
        VALUES (v_id, CONCAT('Hello ', v_fname, '! Welcome to the ', p_course, ' course.'));

    END LOOP;

    CLOSE student_cursor;

    SELECT 'Notifications processed for all students in course' AS Status;
END //

DELIMITER ;

-- Test
CALL notify_students_by_course('Computer Science');
SELECT * FROM student_notifications;

