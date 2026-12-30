/*
    HEXAWARE DATA ENGINEERING TRAINING
    DAY 02 - 29 DECEMBER 2026
    STUDENT MARKS - SQL SERVER PRACTICE

    Based on StudentMarks_Setup.sql and StudentMarks_Exercises.pdf.
    Run setup once. Run the exercise queries after setup.
*/

IF DB_ID(N'StudentMarksLab') IS NULL
    CREATE DATABASE StudentMarksLab;
GO

USE StudentMarksLab;
GO

/* 1. SETUP */

CREATE TABLE dbo.Courses
(
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(30) NOT NULL
);

CREATE TABLE dbo.Students
(
    StudentId INT NOT NULL,
    StudentName VARCHAR(30) NOT NULL,
    CourseId INT NOT NULL,
    Marks INT NOT NULL CHECK (Marks BETWEEN 0 AND 100),
    CONSTRAINT FK_Students_Courses
        FOREIGN KEY (CourseId) REFERENCES dbo.Courses(CourseId)
);

INSERT INTO dbo.Courses (CourseId, CourseName)
VALUES (1, 'SQL'), (2, 'Python'), (3, 'Java'), (4, 'Angular');

INSERT INTO dbo.Students (StudentId, StudentName, CourseId, Marks)
VALUES
(1, 'Asha', 1, 95),
(2, 'Bilal', 1, 90),
(3, 'Diya', 1, 90),
(4, 'Kabir', 1, 80),
(5, 'Meera', 1, 80),
(6, 'Ravi', 1, 75),
(7, 'Sara', 2, 95),
(8, 'Arun', 2, 85),
(9, 'Zoya', 2, 85),
(10, 'John', 2, 65),
(11, 'Isha', 3, 88),
(12, 'Omar', 3, 68);
GO

/* 2. BASIC SELECT */

SELECT * FROM dbo.Students ORDER BY Marks DESC;

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85
ORDER BY Marks DESC;

/* 3. INNER JOIN */

SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C ON S.CourseId = C.CourseId;

SELECT S.StudentName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';

SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;

/* 4. LEFT JOIN */

SELECT C.CourseName, S.StudentName, S.Marks
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S ON C.CourseId = S.CourseId;

SELECT C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;

SELECT C.CourseName, COUNT(S.StudentId) AS StudentCount
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName
ORDER BY C.CourseId;

/* Expected course counts:
   SQL = 6, Python = 4, Java = 2, Angular = 0 */

/* 5. SUBQUERIES */

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MAX(Marks) FROM dbo.Students);

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MIN(Marks) FROM dbo.Students);

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks > (SELECT AVG(Marks) FROM dbo.Students)
ORDER BY Marks DESC;

SELECT StudentName, Marks
FROM dbo.Students
WHERE CourseId =
(
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);

SELECT MAX(Marks) AS SecondHighestMarks
FROM dbo.Students
WHERE Marks < (SELECT MAX(Marks) FROM dbo.Students);

/* 6. RANKING FUNCTIONS */

SELECT StudentName, Marks,
       ROW_NUMBER() OVER
           (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER
           (ORDER BY Marks DESC) AS RankNum,
       DENSE_RANK() OVER
           (ORDER BY Marks DESC) AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;

-- Repeat the ranking exercise for Python students.
SELECT StudentName, Marks,
       ROW_NUMBER() OVER
           (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER
           (ORDER BY Marks DESC) AS RankNum,
       DENSE_RANK() OVER
           (ORDER BY Marks DESC) AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 2
ORDER BY Marks DESC, StudentId;

/* 7. CLUSTERED INDEX, SCAN AND SEEK
   Run this index statement only once. */

CREATE UNIQUE CLUSTERED INDEX IX_StudentId
ON dbo.Students(StudentId);
GO

-- In SSMS press Ctrl+M to include the Actual Execution Plan.
SELECT *
FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;

SELECT *
FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;
GO
