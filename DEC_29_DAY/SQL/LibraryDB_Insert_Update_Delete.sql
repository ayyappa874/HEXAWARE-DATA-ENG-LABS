-- 1. Add Robin Sharma to Authors (gets AuthorId 9)
INSERT INTO Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

-- 2. Add both books by Robin Sharma
INSERT INTO Books (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
    ('The 5 AM Club', 9, 'Self Help', 600, 10),
    ('The Monk Who Sold His Ferrari', 9, 'Self Help', 450, 8);

-- 3. Add Zaid and Kavya (JoiningDate & IsActive fill automatically)
INSERT INTO Members (MemberName, Email, City)
VALUES
    ('Zaid', 'zaid@example.com', 'Hyderabad'),
    ('Kavya', 'kavya@example.com', 'Bangalore');

-- 4. Record Zaid (11) borrowing The 5 AM Club (13)
INSERT INTO Borrowings (MemberId, BookId, BorrowDate, DueDate)
VALUES (11, 13, '2026-12-20', '2027-01-03');





-- 1. Set Atomic Habits price to 650
UPDATE Books SET Price = 650
WHERE BookTitle = 'Atomic Habits';

-- 2. Increase Programming book prices by 10%
UPDATE Books SET Price = Price * 1.10
WHERE Category = 'Programming';

-- 3. Reduce Fiction book prices by 5%
UPDATE Books SET Price = Price * 0.95
WHERE Category = 'Fiction';

-- 4. Change Rahul's city to Bangalore
UPDATE Members SET City = 'Bangalore'
WHERE MemberName = 'Rahul';

-- 5. Mark Neha as inactive
UPDATE Members SET IsActive = 0
WHERE MemberName = 'Neha';

-- 6. Add 5 more copies of Clean Code
UPDATE Books SET AvailableCopies = AvailableCopies + 5
WHERE BookTitle = 'Clean Code';

-- 7. Set Two States copies to 10
UPDATE Books SET AvailableCopies = 10
WHERE BookTitle = 'Two States';

-- 8. Reduce The 5 AM Club copies by 1
UPDATE Books SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club';

-- 9. Set ReturnDate for BorrowId 3
UPDATE Borrowings SET ReturnDate = '2026-01-25'
WHERE BorrowId = 3;

-- 10. Calculate fine for BorrowId 3 (Rs. 10/day -> 6 days = Rs. 60)
UPDATE Borrowings
SET FineAmount = DATEDIFF(DAY, DueDate, ReturnDate) * 10
WHERE BorrowId = 3;


--C. DELETE (Remove data)

-- 1. Delete Kavya's record
DELETE FROM Members WHERE MemberName = 'Kavya';

-- 2. Delete inactive members who never borrowed a book
DELETE FROM Members
WHERE IsActive = 0
  AND MemberId NOT IN (SELECT MemberId FROM Borrowings);

-- 3. Delete The Pilgrimage from Books
DELETE FROM Books WHERE BookTitle = 'The Pilgrimage';

-- 4. Delete authors with no books
DELETE FROM Authors
WHERE AuthorId NOT IN (SELECT AuthorId FROM Books);

-- 5. Delete borrowings returned before 1 Feb 2026
DELETE FROM Borrowings WHERE ReturnDate < '2026-02-01';

-- 6. Try deleting an author who still has books (Expected: Foreign Key Error!)
DELETE FROM Authors WHERE AuthorName = 'Robert Martin';