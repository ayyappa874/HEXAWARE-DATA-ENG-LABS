-- 1. Books with their author names
SELECT b.BookTitle, a.AuthorName
FROM Books b
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;

-- 2. Borrowed books with member names and book titles
SELECT m.MemberName, b.BookTitle, br.BorrowDate, br.ReturnDate
FROM Borrowings br
INNER JOIN Members m ON br.MemberId = m.MemberId
INNER JOIN Books b ON br.BookId = b.BookId;

-- 3. Unreturned books with member names
SELECT m.MemberName, b.BookTitle, br.BorrowDate
FROM Borrowings br
INNER JOIN Members m ON br.MemberId = m.MemberId
INNER JOIN Books b ON br.BookId = b.BookId
WHERE br.ReturnDate IS NULL;






-- 4. All authors and their books (shows authors even if they have NO books)
SELECT a.AuthorName, b.BookTitle
FROM Authors a
LEFT JOIN Books b ON a.AuthorId = b.AuthorId;

-- 5. All members and their borrowings (shows members who NEVER borrowed)
SELECT m.MemberName, br.BookId, br.BorrowDate
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId;

-- 6. Only members who NEVER borrowed a book
SELECT m.MemberName
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId
WHERE br.MemberId IS NULL;

-- 7. Only books that were NEVER borrowed
SELECT b.BookTitle
FROM Books b
LEFT JOIN Borrowings br ON b.BookId = br.BookId
WHERE br.BookId IS NULL;


-- 8. All books with their authors (keeps every book even without an author match)
SELECT a.AuthorName, b.BookTitle
FROM Authors a
RIGHT JOIN Books b ON a.AuthorId = b.AuthorId;


-- 9. All authors and all books, whether matched or not
SELECT a.AuthorName, b.BookTitle
FROM Authors a
FULL OUTER JOIN Books b ON a.AuthorId = b.AuthorId;

-- 10. Pairs of members living in the same city
SELECT m1.MemberName AS Member1, m2.MemberName AS Member2, m1.City
FROM Members m1
INNER JOIN Members m2
    ON m1.City = m2.City
   AND m1.MemberId < m2.MemberId;

   -- 11. Every member paired with every book (10 x 12 = 120 rows)
SELECT m.MemberName, b.BookTitle
FROM Members m
CROSS JOIN Books b;



-- 1. Total number of book titles (Expected: 12)
SELECT COUNT(*) AS TotalBooks FROM Books;

-- 2. Total available copies (Expected: 81)
SELECT SUM(AvailableCopies) AS TotalCopies FROM Books;

-- 3. Highest book price (Expected: 950)
SELECT MAX(Price) AS HighestPrice FROM Books;

-- 4. Lowest book price (Expected: 250)
SELECT MIN(Price) AS LowestPrice FROM Books;

-- 5. Average book price (Expected: ~520.83)
SELECT AVG(Price) AS AveragePrice FROM Books;

-- 6. Total fines collected (Expected: 180)
SELECT SUM(FineAmount) AS TotalFines FROM Borrowings;

-- 7. Count members in each city
SELECT City, COUNT(*) AS TotalMembers
FROM Members
GROUP BY City;

-- 8. Count book titles in each category
SELECT Category, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Category;

-- 9. Average price for each category
SELECT Category, AVG(Price) AS AveragePrice
FROM Books
GROUP BY Category;

-- 10. Books written by each author (includes authors with 0 books)
SELECT a.AuthorName, COUNT(bk.BookId) AS TotalBooks
FROM Authors a
LEFT JOIN Books bk ON a.AuthorId = bk.AuthorId
GROUP BY a.AuthorId, a.AuthorName;

-- 11. Borrowings per member (includes members with 0 borrowings)
SELECT m.MemberName, COUNT(br.BorrowId) AS TotalBorrowings
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName;

-- 12. Members with more than 1 borrowing
SELECT m.MemberName, COUNT(br.BorrowId) AS TotalBorrowings
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(br.BorrowId) > 1;

-- 13. Categories with more than 2 book titles
SELECT Category, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Category
HAVING COUNT(*) > 2;

-- 14. Total fine for each member
SELECT m.MemberName, SUM(br.FineAmount) AS TotalFine
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName;

-- 15. Most frequently borrowed books (including ties)
SELECT bk.BookTitle, COUNT(br.BorrowId) AS BorrowCount
FROM Books bk
INNER JOIN Borrowings br ON bk.BookId = br.BookId
GROUP BY bk.BookId, bk.BookTitle
HAVING COUNT(br.BorrowId) = (
    SELECT MAX(BorrowCount)
    FROM (
        SELECT COUNT(*) AS BorrowCount
        FROM Borrowings
        GROUP BY BookId
    ) AS Counts
);

-- 16. Total inventory value (Price x AvailableCopies)
SELECT SUM(Price * AvailableCopies) AS TotalInventoryValue
FROM Books;



-- 1. Second-highest distinct book price
SELECT MAX(Price) AS SecondHighestPrice
FROM Books
WHERE Price < (SELECT MAX(Price) FROM Books);

-- 2. Books priced above the average price
SELECT BookTitle, Price
FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);

-- 3. Most expensive book in each category
SELECT BookTitle, Category, Price
FROM Books b
WHERE Price = (
    SELECT MAX(b2.Price)
    FROM Books b2
    WHERE b2.Category = b.Category
);

-- 4. Members who borrowed books from more than 1 category
SELECT m.MemberName, COUNT(DISTINCT bk.Category) AS CategoryCount
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
INNER JOIN Books bk ON br.BookId = bk.BookId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(DISTINCT bk.Category) > 1;

-- 5. Members who borrowed books with zero total fine
SELECT m.MemberId, m.MemberName
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName
HAVING SUM(br.FineAmount) = 0;

-- 6. Books still overdue on 29 December 2026
SELECT bk.BookTitle, br.BorrowDate, br.DueDate, br.MemberId
FROM Borrowings br
INNER JOIN Books bk ON br.BookId = bk.BookId
WHERE br.ReturnDate IS NULL AND br.DueDate < '2026-12-29';

-- 7. Pending fines on 29 Dec 2026 (Rs. 10 per overdue day)
SELECT
    br.BorrowId,
    bk.BookTitle,
    br.DueDate,
    DATEDIFF(DAY, br.DueDate, '2026-12-29') AS OverdueDays,
    DATEDIFF(DAY, br.DueDate, '2026-12-29') * 10 AS PendingFine
FROM Borrowings br
INNER JOIN Books bk ON br.BookId = bk.BookId
WHERE br.ReturnDate IS NULL AND br.DueDate < '2026-12-29';

-- 8. Author whose books were borrowed most often (including ties)
SELECT a.AuthorName, COUNT(br.BorrowId) AS TotalBorrowings
FROM Authors a
INNER JOIN Books bk ON a.AuthorId = bk.AuthorId
INNER JOIN Borrowings br ON bk.BookId = br.BookId
GROUP BY a.AuthorId, a.AuthorName
HAVING COUNT(br.BorrowId) = (
    SELECT MAX(AuthorCount)
    FROM (
        SELECT COUNT(br2.BorrowId) AS AuthorCount
        FROM Books bk2
        INNER JOIN Borrowings br2 ON bk2.BookId = br2.BookId
        GROUP BY bk2.AuthorId
    ) AS Counts
);

-- 9. Top 3 members by borrow count (ties broken by smallest MemberId)
SELECT TOP 3 m.MemberId, m.MemberName, COUNT(br.BorrowId) AS BorrowCount
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName
ORDER BY COUNT(br.BorrowId) DESC, m.MemberId ASC;

-- 10. Full borrowing report with status as of 29 Dec 2026
SELECT
    m.MemberName,
    m.City,
    bk.BookTitle,
    a.AuthorName,
    br.BorrowDate,
    br.DueDate,
    br.ReturnDate,
    br.FineAmount,
    CASE
        WHEN br.ReturnDate IS NULL AND br.DueDate < '2026-12-29' THEN 'Overdue'
        WHEN br.ReturnDate IS NULL AND br.DueDate >= '2026-12-29' THEN 'Currently Borrowed'
        WHEN br.ReturnDate <= br.DueDate THEN 'Returned on Time'
        ELSE 'Returned Late'
    END AS BorrowStatus
FROM Borrowings br
INNER JOIN Members m ON br.MemberId = m.MemberId
INNER JOIN Books bk ON br.BookId = bk.BookId
INNER JOIN Authors a ON bk.AuthorId = a.AuthorId;



