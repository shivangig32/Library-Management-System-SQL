
CREATE DATABASE library_db;
USE library_db;

/* TABLE: BOOKS */
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(100),
    category VARCHAR(50),
    available_copies INT
);

/* TABLE: MEMBERS */
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    join_date DATE
);

/* TABLE: LOANS */
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE,
    due_date DATE,
    return_date DATE,
    CONSTRAINT fk_book FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT fk_member FOREIGN KEY (member_id) REFERENCES members(member_id)
);

/* INSERT DATA: BOOKS */
INSERT INTO books (title, author, category, available_copies) VALUES
('DBMS','Korth','Education',5),
('Operating System','Galvin','Education',4),
('Harry Potter','J K Rowling','Fiction',3),
('Data Structures','Sahni','Education',6);

/* INSERT DATA: MEMBERS */
INSERT INTO members (name, email, join_date) VALUES
('Rahul Sharma','rahul@gmail.com','2024-01-01'),
('Neha Verma','neha@gmail.com','2024-01-05'),
('Amit Singh','amit@gmail.com','2024-01-10');

/* INSERT DATA: LOANS */
INSERT INTO loans (book_id, member_id, issue_date, due_date, return_date) VALUES
(1,1,'2024-01-10','2024-01-20',NULL),
(3,2,'2024-01-12','2024-01-22','2024-01-18'),
(2,3,'2024-01-15','2024-01-25',NULL);

/* VIEW: OVERDUE REPORT */
CREATE VIEW overdue_report AS
SELECT 
    m.name AS member_name,
    b.title AS book_title,
    l.issue_date,
    l.due_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
AND l.due_date < CURDATE();

/* TRIGGER: REDUCE BOOK COUNT */
DELIMITER $$

CREATE TRIGGER reduce_book_count
AFTER INSERT ON loans
FOR EACH ROW
BEGIN
    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id;
END$$

DELIMITER ;

/* SAMPLE REPORT QUERIES*/

-- 1. Currently Borrowed Books
SELECT m.name, b.title, l.issue_date, l.due_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL;

-- 2. Total Books in Library
SELECT SUM(available_copies) AS total_available_books
FROM books;

-- 3. Overdue Books Report
SELECT * FROM overdue_report;

select * from books;
select * from members;
select * from loans;
select * from overdue_report;