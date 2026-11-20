-- Experiment 6: Database Triggers
-- Refactored to use 'students' table

USE lab_db;

-- Audit table for student changes
CREATE TABLE IF NOT EXISTS student_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    action VARCHAR(50),
    old_course VARCHAR(100),
    new_course VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

-- Trigger: After Update on students
-- Records course changes in the audit table
CREATE TRIGGER after_student_update
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.course <> NEW.course THEN
        INSERT INTO student_audit (student_id, action, old_course, new_course)
        VALUES (NEW.student_id, 'COURSE_CHANGE', OLD.course, NEW.course);
    END IF;
END //

-- Trigger: Before Delete on students
-- Prevents deletion of students from 'Computer Science' course
CREATE TRIGGER before_student_delete
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    IF OLD.course = 'Computer Science' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Cannot delete students from Computer Science course';
    END IF;
END //

DELIMITER ;

-- Test Triggers
UPDATE students SET course = 'Data Science' WHERE student_id = 1;

-- This should fail if student 1 is in CS
-- DELETE FROM students WHERE student_id = 1;

SELECT * FROM student_audit;

