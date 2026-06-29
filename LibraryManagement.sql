CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(8,2),
    published_date DATE,
    in_stock INT DEFAULT 1);
    
    INSERT INTO Books(title,isbn,price,published_date,in_stock)
VALUES
('Java Programming','9781111111111',450.00,'2021-05-10',5),
('History of India','9782222222222',350.00,'2018-03-15',2),
('Python Basics','9783333333333',500.00,'2023-08-20',8),
('World History','9784444444444',650.00,'2019-07-11',0),
('Database Systems','9785555555555',550.00,'2024-01-01',DEFAULT);

SELECT * FROM Books;

ALTER TABLE Books
RENAME COLUMN title TO book_title;

ALTER TABLE Books
MODIFY COLUMN price FLOAT;

ALTER TABLE Books
ADD COLUMN author_name VARCHAR(50)
NOT NULL
DEFAULT 'Unknown';

UPDATE Books
SET price = price * 0.9
WHERE published_date < '2020-01-01'
AND book_id > 0;

DELETE FROM Books
WHERE in_stock = 0;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM Books
WHERE in_stock = 0;

ALTER TABLE Books
AUTO_INCREMENT = 101;

SELECT
book_title,
price,
published_date
FROM Books
WHERE book_title LIKE '%History%'
AND price > 300
ORDER BY price DESC;

CREATE TABLE Members(
member_id INT PRIMARY KEY AUTO_INCREMENT,
member_name VARCHAR(100) NOT NULL,
join_date DATE NOT NULL DEFAULT (CURRENT_DATE));

INSERT INTO Members(member_name,join_date)
VALUES
('Rahul','2024-01-20'),
('Anil','2023-08-10'),
('Kiran','2024-06-12'),
('Ajay','2024-03-30');

SELECT *
FROM Members
WHERE YEAR(join_date)=2024
ORDER BY member_name;

SELECT * FROM Books;

SELECT * FROM Members;


