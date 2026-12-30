/*
    HEXAWARE DATA ENGINEERING TRAINING
    DAY 02 - 29 DECEMBER 2026
    LIBRARY MANAGEMENT SYSTEM - SQL SERVER PRACTICE

    Source: LibraryDB_SQL_Server_Exercise PDF supplied for Day 02.
    Run the sections in order in SQL Server Management Studio (SSMS).
    The INSERT section is intended to run once on empty tables.
*/

IF DB_ID(N'LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;
GO

USE LibraryDB;
GO

/* 1. CREATE TABLES */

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
    AuthorId INT NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0),
    CONSTRAINT FK_Books_Authors
        FOREIGN KEY (AuthorId) REFERENCES dbo.Authors(AuthorId)
);

CREATE TABLE dbo.Members
(
    MemberId INT IDENTITY(1,1) PRIMARY KEY,
    MemberName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    City VARCHAR(50) NOT NULL,
    JoiningDate DATE DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1
);

CREATE TABLE dbo.Borrowings
(
    BorrowId INT IDENTITY(1,1) PRIMARY KEY,
    MemberId INT NOT NULL,
    BookId INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) DEFAULT 0 CHECK (FineAmount >= 0),
    CONSTRAINT FK_Borrowings_Members
        FOREIGN KEY (MemberId) REFERENCES dbo.Members(MemberId),
    CONSTRAINT FK_Borrowings_Books
        FOREIGN KEY (BookId) REFERENCES dbo.Books(BookId)
);
GO

/* 2. INSERT SAMPLE DATA
   Insert parent records before child records because of foreign keys. */

INSERT INTO dbo.Authors (AuthorName, Country)
VALUES
('James Clear', 'USA'), ('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'), ('J K Rowling', 'UK'),
('Morgan Housel', 'USA'), ('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'), ('George Orwell', 'UK');

INSERT INTO dbo.Books
    (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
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

INSERT INTO dbo.Members (MemberName, Email, City, JoiningDate)
VALUES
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
    (MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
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

/* 3. VALIDATE THE INITIAL DATA */

SELECT COUNT(*) AS AuthorCount FROM dbo.Authors;       -- 8
SELECT COUNT(*) AS BookCount FROM dbo.Books;           -- 12
SELECT COUNT(*) AS MemberCount FROM dbo.Members;       -- 10
SELECT COUNT(*) AS BorrowingCount FROM dbo.Borrowings; -- 15

SELECT COUNT(*) AS UnreturnedBooks
FROM dbo.Borrowings
WHERE ReturnDate IS NULL;

SELECT SUM(FineAmount) AS TotalFines
FROM dbo.Borrowings;

/* 4. BASIC SELECT QUERIES */

SELECT * FROM dbo.Authors;
SELECT BookTitle, Price FROM dbo.Books;
SELECT * FROM dbo.Books WHERE Category = 'Fiction';
SELECT * FROM dbo.Books WHERE Price > 500;
SELECT * FROM dbo.Books WHERE Price BETWEEN 300 AND 700;
SELECT * FROM dbo.Members WHERE City = 'Hyderabad';
SELECT * FROM dbo.Members WHERE City IN ('Hyderabad', 'Chennai');
SELECT * FROM dbo.Members WHERE MemberName LIKE 'A%';
SELECT * FROM dbo.Books WHERE BookTitle LIKE '%Clean%';
SELECT * FROM dbo.Books WHERE AvailableCopies < 5;
SELECT * FROM dbo.Books WHERE AvailableCopies = 0;
SELECT TOP 5 * FROM dbo.Books ORDER BY Price DESC;
SELECT DISTINCT Category FROM dbo.Books;
SELECT * FROM dbo.Books ORDER BY Price DESC;
SELECT * FROM dbo.Members WHERE JoiningDate > '2025-06-01';
SELECT * FROM dbo.Borrowings WHERE ReturnDate IS NULL;
SELECT * FROM dbo.Borrowings WHERE FineAmount > 0;
SELECT * FROM dbo.Borrowings
WHERE BorrowDate >= '2026-02-01' AND BorrowDate < '2026-03-01';

/* 5. INNER JOIN */

SELECT B.BookTitle, A.AuthorName
FROM dbo.Books AS B
INNER JOIN dbo.Authors AS A ON B.AuthorId = A.AuthorId;

SELECT B.BookTitle, A.AuthorName, A.Country
FROM dbo.Books AS B
INNER JOIN dbo.Authors AS A ON B.AuthorId = A.AuthorId;

SELECT M.MemberName, B.BookTitle
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId;

SELECT M.MemberName, B.BookTitle, BR.BorrowDate
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId;

SELECT M.MemberName, B.BookTitle, BR.FineAmount
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
WHERE BR.FineAmount > 0;

SELECT B.BookTitle, M.MemberName
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
WHERE M.City = 'Hyderabad';

SELECT B.BookTitle, M.MemberName
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
WHERE B.Category = 'Programming';

SELECT M.MemberName, B.BookTitle, A.AuthorName, BR.BorrowDate
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
INNER JOIN dbo.Authors AS A ON B.AuthorId = A.AuthorId;

/* 6. LEFT JOIN */

SELECT M.MemberName, BR.BorrowId, BR.BorrowDate
FROM dbo.Members AS M
LEFT JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId;

SELECT M.*
FROM dbo.Members AS M
LEFT JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId
WHERE BR.BorrowId IS NULL;

SELECT B.BookTitle, BR.BorrowId, BR.BorrowDate
FROM dbo.Books AS B
LEFT JOIN dbo.Borrowings AS BR ON B.BookId = BR.BookId;

SELECT B.*
FROM dbo.Books AS B
LEFT JOIN dbo.Borrowings AS BR ON B.BookId = BR.BookId
WHERE BR.BorrowId IS NULL;

SELECT A.*
FROM dbo.Authors AS A
LEFT JOIN dbo.Books AS B ON A.AuthorId = B.AuthorId
WHERE B.BookId IS NULL;

/* 7. RIGHT JOIN, FULL OUTER JOIN, SELF JOIN AND CROSS JOIN */

SELECT A.AuthorName, B.BookTitle
FROM dbo.Books AS B
RIGHT JOIN dbo.Authors AS A ON B.AuthorId = A.AuthorId;

SELECT M.MemberName, BR.BorrowId
FROM dbo.Borrowings AS BR
RIGHT JOIN dbo.Members AS M ON BR.MemberId = M.MemberId;

SELECT A.AuthorName, B.BookTitle
FROM dbo.Authors AS A
FULL OUTER JOIN dbo.Books AS B ON A.AuthorId = B.AuthorId;

SELECT A.AuthorId, A.AuthorName, B.BookId, B.BookTitle
FROM dbo.Authors AS A
FULL OUTER JOIN dbo.Books AS B ON A.AuthorId = B.AuthorId
WHERE A.AuthorId IS NULL OR B.BookId IS NULL;

SELECT M1.MemberName, M2.MemberName, M1.City
FROM dbo.Members AS M1
INNER JOIN dbo.Members AS M2
    ON M1.City = M2.City AND M1.MemberId < M2.MemberId;

SELECT B1.BookTitle, B2.BookTitle, B1.AuthorId
FROM dbo.Books AS B1
INNER JOIN dbo.Books AS B2
    ON B1.AuthorId = B2.AuthorId AND B1.BookId < B2.BookId;

SELECT M.MemberName, B.BookTitle
FROM dbo.Members AS M
CROSS JOIN dbo.Books AS B;

/* 8. AGGREGATE FUNCTIONS, GROUP BY AND HAVING */

SELECT COUNT(*) AS TotalBooks FROM dbo.Books;
SELECT SUM(AvailableCopies) AS TotalAvailableCopies FROM dbo.Books;
SELECT MAX(Price) AS HighestPrice FROM dbo.Books;
SELECT MIN(Price) AS LowestPrice FROM dbo.Books;
SELECT AVG(Price) AS AveragePrice FROM dbo.Books;
SELECT SUM(FineAmount) AS TotalFines FROM dbo.Borrowings;

SELECT City, COUNT(*) AS MemberCount
FROM dbo.Members GROUP BY City;

SELECT Category, COUNT(*) AS BookCount
FROM dbo.Books GROUP BY Category;

SELECT Category, AVG(Price) AS AveragePrice
FROM dbo.Books GROUP BY Category;

SELECT A.AuthorName, COUNT(B.BookId) AS BookCount
FROM dbo.Authors AS A
LEFT JOIN dbo.Books AS B ON A.AuthorId = B.AuthorId
GROUP BY A.AuthorId, A.AuthorName;

SELECT M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM dbo.Members AS M
LEFT JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;

SELECT M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM dbo.Members AS M
INNER JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(BR.BorrowId) > 1;

SELECT Category, COUNT(*) AS BookCount
FROM dbo.Books
GROUP BY Category
HAVING COUNT(*) > 2;

SELECT M.MemberName, SUM(BR.FineAmount) AS TotalFine
FROM dbo.Members AS M
INNER JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;

SELECT B.BookTitle, COUNT(*) AS TimesBorrowed
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
GROUP BY B.BookId, B.BookTitle
HAVING COUNT(*) =
(
    SELECT MAX(BorrowCount)
    FROM
    (
        SELECT COUNT(*) AS BorrowCount
        FROM dbo.Borrowings
        GROUP BY BookId
    ) AS X
);

SELECT SUM(Price * AvailableCopies) AS InventoryValue
FROM dbo.Books;

/* 9. CHALLENGE QUERIES AND SUBQUERIES */

SELECT MAX(Price) AS SecondHighestPrice
FROM dbo.Books
WHERE Price < (SELECT MAX(Price) FROM dbo.Books);

SELECT *
FROM dbo.Books
WHERE Price > (SELECT AVG(Price) FROM dbo.Books);

SELECT B.Category, B.BookTitle, B.Price
FROM dbo.Books AS B
WHERE B.Price =
(
    SELECT MAX(B2.Price)
    FROM dbo.Books AS B2
    WHERE B2.Category = B.Category
);

SELECT M.MemberName
FROM dbo.Members AS M
INNER JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(DISTINCT B.Category) > 1;

SELECT M.MemberName
FROM dbo.Members AS M
WHERE EXISTS
(
    SELECT 1 FROM dbo.Borrowings AS BR
    WHERE BR.MemberId = M.MemberId
)
AND NOT EXISTS
(
    SELECT 1 FROM dbo.Borrowings AS BR
    WHERE BR.MemberId = M.MemberId AND BR.FineAmount > 0
);

-- Overdue as of 29 December 2026.
SELECT M.MemberName, B.BookTitle, BR.DueDate
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29';

SELECT M.MemberName, B.BookTitle,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') * 10 AS PendingFine
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29';

SELECT TOP 1 WITH TIES A.AuthorName, COUNT(*) AS BorrowCount
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
INNER JOIN dbo.Authors AS A ON B.AuthorId = A.AuthorId
GROUP BY A.AuthorId, A.AuthorName
ORDER BY COUNT(*) DESC;

SELECT TOP 3 M.MemberId, M.MemberName, COUNT(BR.BorrowId) AS BorrowCount
FROM dbo.Members AS M
INNER JOIN dbo.Borrowings AS BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
ORDER BY COUNT(BR.BorrowId) DESC, M.MemberId;

SELECT M.MemberName, M.City, B.BookTitle, A.AuthorName,
       BR.BorrowDate, BR.DueDate, BR.ReturnDate, BR.FineAmount,
       CASE
           WHEN BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29'
               THEN 'Overdue'
           WHEN BR.ReturnDate IS NULL THEN 'Currently Borrowed'
           WHEN BR.ReturnDate <= BR.DueDate THEN 'Returned on Time'
           ELSE 'Returned Late'
       END AS BorrowStatus
FROM dbo.Borrowings AS BR
INNER JOIN dbo.Members AS M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books AS B ON BR.BookId = B.BookId
INNER JOIN dbo.Authors AS A ON B.AuthorId = A.AuthorId;

/* 10. INSERT PRACTICE */

INSERT INTO dbo.Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

DECLARE @RobinAuthorId INT = SCOPE_IDENTITY();

INSERT INTO dbo.Books (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club', @RobinAuthorId, 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari', @RobinAuthorId, 'Self Help', 450, 8);

INSERT INTO dbo.Members (MemberName, Email, City)
VALUES
('Zaid', 'zaid@example.com', 'Hyderabad'),
('Kavya', 'kavya@example.com', 'Bangalore');

DECLARE @ZaidId INT =
    (SELECT MemberId FROM dbo.Members WHERE Email = 'zaid@example.com');
DECLARE @FiveAmBookId INT =
    (SELECT BookId FROM dbo.Books WHERE BookTitle = 'The 5 AM Club');

INSERT INTO dbo.Borrowings
    (MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
(@ZaidId, @FiveAmBookId, '2026-12-20', '2027-01-03', NULL, 0);

/* 11. UPDATE PRACTICE */

UPDATE dbo.Books SET Price = 650
WHERE BookTitle = 'Atomic Habits';

UPDATE dbo.Books SET Price = Price * 1.10
WHERE Category = 'Programming';

UPDATE dbo.Books SET Price = Price * 0.95
WHERE Category = 'Fiction';

UPDATE dbo.Members SET City = 'Bangalore'
WHERE MemberName = 'Rahul';

UPDATE dbo.Members SET IsActive = 0
WHERE MemberName = 'Neha';

UPDATE dbo.Books SET AvailableCopies = AvailableCopies + 5
WHERE BookTitle = 'Clean Code';

UPDATE dbo.Books SET AvailableCopies = 10
WHERE BookTitle = 'Two States';

UPDATE dbo.Books SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club';

UPDATE dbo.Borrowings SET ReturnDate = '2026-01-25'
WHERE BorrowId = 3;

UPDATE dbo.Borrowings
SET FineAmount =
    CASE
        WHEN ReturnDate > DueDate
            THEN DATEDIFF(DAY, DueDate, ReturnDate) * 10
        ELSE 0
    END
WHERE BorrowId = 3;

/* 12. DELETE PRACTICE
   Check the rows with SELECT before running DELETE statements. */

-- Delete Kavya only when no borrowing record references her.
DELETE FROM dbo.Members
WHERE Email = 'kavya@example.com'
AND NOT EXISTS
(
    SELECT 1 FROM dbo.Borrowings AS BR
    WHERE BR.MemberId = Members.MemberId
);

DELETE FROM dbo.Members
WHERE IsActive = 0
AND NOT EXISTS
(
    SELECT 1 FROM dbo.Borrowings AS BR
    WHERE BR.MemberId = Members.MemberId
);

DELETE FROM dbo.Books
WHERE BookTitle = 'The Pilgrimage'
AND NOT EXISTS
(
    SELECT 1 FROM dbo.Borrowings AS BR
    WHERE BR.BookId = Books.BookId
);

DELETE FROM dbo.Authors
WHERE NOT EXISTS
(
    SELECT 1 FROM dbo.Books AS B
    WHERE B.AuthorId = Authors.AuthorId
);

DELETE FROM dbo.Borrowings
WHERE ReturnDate < '2026-02-01';

-- This intentionally fails while child Books still reference the author.
-- DELETE FROM dbo.Authors WHERE AuthorId = 2;

-- Final verification
SELECT * FROM dbo.Authors;
SELECT * FROM dbo.Books;
SELECT * FROM dbo.Members;
SELECT * FROM dbo.Borrowings;
GO
