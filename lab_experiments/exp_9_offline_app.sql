-- Application 1: Library (SQL, Trigger, Procedure)
USE lab_db;
CREATE TABLE books (id INT PRIMARY KEY, title VARCHAR(20), qty INT);
CREATE TABLE issues (id INT AUTO_INCREMENT PRIMARY KEY, bid INT);

DELIMITER //
CREATE TRIGGER trg AFTER INSERT ON issues FOR EACH ROW 
BEGIN UPDATE books SET qty = qty - 1 WHERE id = NEW.bid; END //

CREATE PROCEDURE issue_bk(IN b_id INT) 
BEGIN INSERT INTO issues(bid) VALUES (b_id); END //
DELIMITER ;

INSERT INTO books VALUES (1, 'DBMS', 5);
CALL issue_bk(1);
SELECT * FROM books;

-- Application 2: Sales (SQL, Function, Procedure)
CREATE TABLE products (id INT PRIMARY KEY, price INT);
CREATE TABLE sales (id INT AUTO_INCREMENT PRIMARY KEY, pid INT, total INT);

DELIMITER //
CREATE FUNCTION calc(q INT, p INT) RETURNS INT DETERMINISTIC
BEGIN RETURN q * p; END //

CREATE PROCEDURE add_sale(IN p_id INT, IN q INT)
BEGIN 
    DECLARE p INT;
    SELECT price INTO p FROM products WHERE id = p_id;
    INSERT INTO sales(pid, total) VALUES (p_id, calc(q, p)); 
END //
DELIMITER ;

INSERT INTO products VALUES (1, 500);
CALL add_sale(1, 2);
SELECT * FROM sales;


