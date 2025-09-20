-- Library Management System

-- 1. Create the database
CREATE DATABASE library_management;

-- 2. Select the database
USE library_management;

-- TABLES

-- Authors
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Nationality VARCHAR(50)
);

-- Categories
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

-- Books
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    YearPublished YEAR,
    CopiesAvailable INT DEFAULT 1,
    CategoryID INT,
    AuthorID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- Members
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(200),
    JoinDate DATE NOT NULL
);

-- Borrow Records
CREATE TABLE BorrowRecords (
    BorrowID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- Staff
CREATE TABLE Staff (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL
);

-- SAMPLE DATA

-- Authors
INSERT INTO Authors (Name, Nationality) VALUES
('J.K. Rowling', 'British'),
('Chinua Achebe', 'Nigerian'),
('George Orwell', 'British'),
('Ngugi wa Thiong\'o', 'Kenyan');

-- Categories
INSERT INTO Categories (CategoryName) VALUES
('Fiction'),
('Science'),
('History'),
('Children'),
('Philosophy');

-- Books
INSERT INTO Books (Title, ISBN, YearPublished, CopiesAvailable, CategoryID, AuthorID) VALUES
('Harry Potter and the Philosopher\'s Stone', '9780747532699', 1997, 5, 1, 1),
('Things Fall Apart', '9780385474542', 1958, 3, 1, 2),
('1984', '9780451524935', 1949, 4, 1, 3),
('Petals of Blood', '9780435905484', 1977, 2, 1, 4),
('A Brief History of Time', '9780553380163', 1988, 6, 2, 3);

-- Members
INSERT INTO Members (Name, Email, Phone, Address, JoinDate) VALUES
('Alice Johnson', 'alice@example.com', '0712345678', 'Nairobi, Kenya', '2023-01-15'),
('Brian Smith', 'brian@example.com', '0723456789', 'Kisumu, Kenya', '2023-02-20'),
('Catherine Wangui', 'catherine@example.com', '0734567890', 'Nyeri, Kenya', '2023-03-10'),
('David Kamau', 'david@example.com', '0745678901', 'Mombasa, Kenya', '2023-04-05'),
('Eva Otieno', 'eva@example.com', '0756789012', 'Eldoret, Kenya', '2023-05-22');

-- Borrow Records
INSERT INTO BorrowRecords (BookID, MemberID, BorrowDate, DueDate, ReturnDate) VALUES
(1, 1, '2023-06-01', '2023-06-15', '2023-06-10'),
(2, 2, '2023-06-03', '2023-06-17', NULL),
(3, 3, '2023-06-05', '2023-06-19', '2023-06-18'),
(4, 4, '2023-06-07', '2023-06-21', NULL),
(5, 5, '2023-06-10', '2023-06-24', NULL);

-- Staff
INSERT INTO Staff (Name, Role, HireDate) VALUES
('Mary Njeri', 'Head Librarian', '2021-01-10'),
('John Mwangi', 'Assistant Librarian', '2022-05-15'),
('Grace Achieng', 'Library Clerk', '2023-03-01');


-- SAMPLE QUERIES 

-- 1. View all books with their authors and categories
SELECT 
    b.Title, 
    b.ISBN, 
    a.Name AS Author, 
    c.CategoryName AS Category, 
    b.CopiesAvailable
FROM Books b
JOIN Authors a ON b.AuthorID = a.AuthorID
JOIN Categories c ON b.CategoryID = c.CategoryID;

-- 2. List all borrowed books with member names
SELECT 
    br.BorrowID,
    m.Name AS Member,
    b.Title AS Book,
    br.BorrowDate,
    br.DueDate,
    br.ReturnDate
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID;

-- 3. Show all currently borrowed (not yet returned) books
SELECT 
    m.Name AS Member,
    b.Title AS Book,
    br.BorrowDate,
    br.DueDate
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE br.ReturnDate IS NULL;

-- 4. Find overdue books
SELECT 
    m.Name AS Member,
    b.Title AS Book,
    br.DueDate
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE br.ReturnDate IS NULL 
  AND br.DueDate < CURDATE();

-- 5. Count how many books each member has borrowed
SELECT 
    m.Name AS Member,
    COUNT(br.BorrowID) AS TotalBorrowed
FROM Members m
LEFT JOIN BorrowRecords br ON m.MemberID = br.MemberID
GROUP BY m.Name;
