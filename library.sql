-- creating the library management database
CREATE DATABASE library_management;
USE library_management;
-- creating books table
CREATE TABLE books(
book_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(200) NOT NULL,
author VARCHAR(100) NOT NULL
); 
-- creating readers table
CREATE TABLE readers(
reader_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL
);      
-- one-to-one relationship
CREATE TABLE library_cards(
card_id INT AUTO_INCREMENT PRIMARY KEY,
reader_id INT UNIQUE,
issue_date DATE NOT NULL,
FOREIGN KEY (reader_id) REFERENCES readers(reader_id)
);
-- one-to-many relationship
CREATE TABLE borrowed_books(
borrowed_id INT AUTO_INCREMENT PRIMARY KEY,
reader_id INT,
book_id INT,
borrow_date DATE,
return_date DATE,
FOREIGN KEY (reader_id) REFERENCES readers(reader_id),
FOREIGN KEY (book_id) REFERENCES books(book_id)
);
-- many-to-many relationship
CREATE TABLE categories(
category_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(60) UNIQUE NOT NULL
);
CREATE TABLE book_categoeries(
book_id INT,
category_id INT,
PRIMARY KEY (book_id, category_id),
FOREIGN KEY (book_id) REFERENCES books(book_id),
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
-- testing the library db
-- 1.adding readers
INSERT INTO readers( name,email)
VALUES
('Job Kabu', 'jobk@gmail.com'),
('Nana Kwaba','knana@gmail.com'),
('Joel Msomi','msomi@gmal.com');
-- 2. adding books
INSERT INTO books(title, author)
VALUES
('Little Women', 'Louisa May'),
('The Adventures of Tom Sawyer','Mark Twain'),
('Harry Potter and the Sorcerer"s stone','J.K Rowling'),
('Clean code','Robert C.M');
-- 3. adding the library cards
INSERT INTO library_cards(reader_id, issue_date)
VALUES
(1,'2025-01-10'),
(2,'2025-02-15'),
(3,'2025-03-20');
-- 4. adding into the categories
INSERT INTO categories (name)
VALUES
('Fiction'),
('Empowerment'),
('Software Engineeering');
-- inserting the book-category
INSERT INTO book_categoeries (book_id, category_id)
VALUES
(1,2),
(2,1),
(3,1),
(4,3);
-- doing the one-to-one 
INSERT INTO borrowed_books(reader_id,book_id,borrow_date,return_date)
VALUES
(1,2, '2025-09-01','2025-09-20'),
(2,1,'2025-09-05','2025-09-19'),
(3,1,'2025-09-07','2025-09-16');