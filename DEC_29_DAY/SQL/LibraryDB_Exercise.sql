/*
    Day 02 - Library Management System
    SQL Server / SSMS
    Source: LibraryDB_SQL_Server_Exercise.pdf

    Run the setup section once in a practice SQL Server instance.
    The assignment's INSERT/UPDATE/DELETE exercises are separated from
    the initial sample data so that original validation results can be checked first.
*/
IF DB_ID(N'LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;
GO
USE LibraryDB;
GO

-- Create the tables in parent-to-child order.
CREATE TABLE dbo.Authors
(
    AuthorId INT IDENTITY(1,1) PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
);

CREATE TABLE dbo.Books
(
    BookId INT IDENTITY(1,1) PRIMARY KEY,
    BookTitle VARCHAR(150) NOT NULL,
    AuthorId INT NOT NULL REFERENCES dbo.Authors(AuthorId),
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0)
);

CREATE TABLE dbo.Members
(
    MemberId INT IDENTITY(1,1) PRIMARY KEY,
    MemberName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    City VARCHAR(50) NOT NULL,
    JoiningDate DATE NOT NULL DEFAULT (CONVERT(date, GETDATE())),
    IsActive BIT NOT NULL DEFAULT (1)
);

CREATE TABLE dbo.Borrowings
(
    BorrowId INT IDENTITY(1,1) PRIMARY KEY,
    MemberId INT NOT NULL REFERENCES dbo.Members(MemberId),
    BookId INT NOT NULL REFERENCES dbo.Books(BookId),
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) NOT NULL DEFAULT (0) CHECK (FineAmount >= 0)
);
GO

-- Insert parent records first.
INSERT INTO dbo.Authors (AuthorName, Country) VALUES
('James Clear', 'USA'),
('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'),
('J K Rowling', 'UK'),
('Morgan Housel', 'USA'),
('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'),
('George Orwell', 'UK');

INSERT INTO dbo.Books (BookTitle, AuthorId, Category, Price, AvailableCopies) VALUES
('Atomic Habits', 1, 'Self Help', 550, 10),
('Clean Code', 2, 'Programming', 850, 5),
('Clean Architecture', 2, 'Programming', 950, 3),
('Wings of Fire', 3, 'Biography', 350, 12),
('Ignited Minds', 3, 'Motivation', 300, 8),
('Harry Potter 1', 4, 'Fiction', 650, 6),
('Harry Potter 2', 4, 'Fiction', 700, 4),
('Psychology of Money', 5, 'Finance', 450, 15),
('Five Point Someone', 6, 'Fiction', 250, 7),
('Two States', 6, 'Fiction', 300, 0),
('The Alchemist', 7, 'Fiction', 400, 9),
('The Pilgrimage', 7, 'Fiction', 500, 2);

INSERT INTO dbo.Members (MemberName, Email, City, JoiningDate) VALUES
('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
('Neha', 'neha@example.com', 'Delhi', '2025-10-22');

INSERT INTO dbo.Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount) VALUES
(1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
(2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
(3, 4, '2026-01-05', '2026-01-19', NULL, 0),
(4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
(1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
(5, 6, '2026-02-03', '2026-02-17', NULL, 0),
(6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
(7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
(2, 1, '2026-03-01', '2026-03-15', NULL, 0),
(3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
(4, 2, '2026-03-05', '2026-03-19', NULL, 0),
(8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
(1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
(5, 3, '2026-04-03', '2026-04-17', NULL, 0),
(6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);
GO

-- Initial validation: expected counts are documented in the assignment.
SELECT 'Authors' AS Measure, COUNT(*) AS ActualValue FROM dbo.Authors
UNION ALL SELECT 'Books', COUNT(*) FROM dbo.Books
UNION ALL SELECT 'Members', COUNT(*) FROM dbo.Members
UNION ALL SELECT 'Borrowings', COUNT(*) FROM dbo.Borrowings;

SELECT COUNT(*) AS UnreturnedBooks
FROM dbo.Borrowings WHERE ReturnDate IS NULL;

SELECT SUM(FineAmount) AS TotalRecordedFines
FROM dbo.Borrowings;

SELECT DISTINCT Category FROM dbo.Books ORDER BY Category;

-- Examples of SELECT, filtering, sorting and joins.
SELECT * FROM dbo.Authors;
SELECT BookTitle, Price FROM dbo.Books ORDER BY Price DESC;
SELECT * FROM dbo.Books WHERE Category = 'Fiction';
SELECT * FROM dbo.Books WHERE Price BETWEEN 300 AND 700;
SELECT * FROM dbo.Members WHERE City IN ('Hyderabad', 'Chennai');
SELECT B.BookTitle, A.AuthorName, A.Country
FROM dbo.Books AS B
INNER JOIN dbo.Authors AS A ON A.AuthorId = B.AuthorId;

-- LEFT JOIN: retain members even when they have no borrowing rows.
SELECT M.MemberName, B.BorrowId, B.BookId
FROM dbo.Members AS M
LEFT JOIN dbo.Borrowings AS B ON B.MemberId = M.MemberId;

-- Aggregation: count books per category.
SELECT Category, COUNT(*) AS BookCount, AVG(Price) AS AveragePrice
FROM dbo.Books
GROUP BY Category
HAVING COUNT(*) >= 1;

-- Challenge report: one row per borrowing, status as of 29 Dec 2026.
SELECT M.MemberName, M.City, BK.BookTitle, A.AuthorName,
       BR.BorrowDate, BR.DueDate, BR.ReturnDate, BR.FineAmount,
       CASE
           WHEN BR.ReturnDate IS NOT NULL AND BR.ReturnDate <= BR.DueDate
               THEN 'Returned on Time'
           WHEN BR.ReturnDate IS NOT NULL AND BR.ReturnDate > BR.DueDate
               THEN 'Returned Late'
           WHEN BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29'
               THEN 'Overdue'
           ELSE 'Currently Borrowed'
       END AS BorrowStatus
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON M.MemberId = BR.MemberId
INNER JOIN dbo.Books AS BK ON BK.BookId = BR.BookId
INNER JOIN dbo.Authors AS A ON A.AuthorId = BK.AuthorId
ORDER BY BR.BorrowDate;
