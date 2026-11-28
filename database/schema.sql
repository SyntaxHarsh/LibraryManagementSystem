-- ========================================================
-- Database Schema for Library Management System
-- Database: library_db
-- ========================================================

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- 1. Ensure 'admin' user exists with full privileges (password: admin)
CREATE USER IF NOT EXISTS 'admin'@'localhost' IDENTIFIED BY 'admin';
GRANT ALL PRIVILEGES ON library_db.* TO 'admin'@'localhost';
FLUSH PRIVILEGES;

-- 2. Books Table (Module 2 & 3)
CREATE TABLE IF NOT EXISTS Books (
    Book_ID VARCHAR(20) PRIMARY KEY,
    Book_Name VARCHAR(150) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    Publisher VARCHAR(100),
    Quantity INT NOT NULL DEFAULT 0
);

-- 3. Issue Table (Module 5 & 6)
CREATE TABLE IF NOT EXISTS Issue (
    Issue_ID INT PRIMARY KEY AUTO_INCREMENT,
    Roll_No VARCHAR(30) NOT NULL,
    Book_ID VARCHAR(20) NOT NULL,
    Issue_Date DATE NOT NULL,
    Return_Date DATE DEFAULT NULL,
    CONSTRAINT fk_book FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 4. Sample Initial Books
INSERT INTO Books (Book_ID, Book_Name, Author, Publisher, Quantity) VALUES
('B101', 'Java: The Complete Reference', 'Herbert Schildt', 'McGraw Hill', 5),
('B102', 'Head First Servlets and JSP', 'Bryan Basham', 'OReilly', 3),
('B103', 'Database System Concepts', 'Silberschatz', 'McGraw Hill', 4),
('B104', 'Clean Code', 'Robert C. Martin', 'Prentice Hall', 2)
ON DUPLICATE KEY UPDATE Book_ID=Book_ID;
