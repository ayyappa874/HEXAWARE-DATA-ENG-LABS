/*
    Hexaware Data Engineering Training
    Day 01 | 28 December 2026
    Exercise: Employee Management System
    Platform: Microsoft SQL Server (T-SQL) / SSMS

    Run the sections in order. Run SELECT and aggregate challenges before
    UPDATE and DELETE if you want to inspect the original inserted data.
*/

-- =========================================================
-- 1. CREATE DATABASE
-- =========================================================
IF DB_ID(N'EmployeeDB') IS NULL
    CREATE DATABASE EmployeeDB;
GO

USE EmployeeDB;
GO

-- =========================================================
-- 2. CREATE TABLE
-- =========================================================
IF OBJECT_ID(N'dbo.Employees', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employees
    (
        EmployeeId   INT IDENTITY(1,1) PRIMARY KEY,
        EmployeeName VARCHAR(100) NOT NULL,
        Department   VARCHAR(50) NOT NULL,
        Salary       DECIMAL(10,2) CHECK (Salary > 0),
        City         VARCHAR(50),
        JoiningDate  DATE,
        IsActive     BIT DEFAULT (1)
    );
END;
GO

-- =========================================================
-- 3. INSERT TEN EMPLOYEES
-- =========================================================
INSERT INTO dbo.Employees
    (EmployeeName, Department, Salary, City, JoiningDate)
VALUES
    ('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
    ('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
    ('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
    ('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
    ('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
    ('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
    ('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
    ('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
    ('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
    ('Neha', 'IT', 60000, 'Pune', '2023-07-22');
GO

-- =========================================================
-- 4. READ / SELECT EXERCISES
-- =========================================================

-- 4.1 Retrieve all employees.
SELECT * FROM dbo.Employees;

-- 4.2 Display employee names and salaries.
SELECT EmployeeName, Salary FROM dbo.Employees;

-- 4.3 Employees working in IT.
SELECT * FROM dbo.Employees WHERE Department = 'IT';

-- 4.4 Employees earning more than 50000.
SELECT * FROM dbo.Employees WHERE Salary > 50000;

-- 4.5 Employees living in Hyderabad.
SELECT * FROM dbo.Employees WHERE City = 'Hyderabad';

-- 4.6 Employees earning between 40000 and 70000 (inclusive).
SELECT * FROM dbo.Employees WHERE Salary BETWEEN 40000 AND 70000;

-- 4.7 Employees whose names start with A.
SELECT * FROM dbo.Employees WHERE EmployeeName LIKE 'A%';

-- 4.8 Employees belonging to IT or HR.
SELECT * FROM dbo.Employees WHERE Department IN ('IT', 'HR');

-- 4.9 Employees who joined after 1 January 2023.
SELECT * FROM dbo.Employees WHERE JoiningDate > '2023-01-01';

-- 4.10 Employees in descending order of salary.
SELECT * FROM dbo.Employees ORDER BY Salary DESC;

-- 4.11 Top three highest-paid employees.
SELECT TOP (3) * FROM dbo.Employees ORDER BY Salary DESC, EmployeeId;

-- 4.12 Distinct department names.
SELECT DISTINCT Department FROM dbo.Employees;

-- 4.13 IT employees earning above 60000.
SELECT * FROM dbo.Employees
WHERE Department = 'IT' AND Salary > 60000;

-- 4.14 Employees who do not belong to Sales.
SELECT * FROM dbo.Employees WHERE Department <> 'Sales';

-- 4.15 Employees whose names end with a.
SELECT * FROM dbo.Employees WHERE EmployeeName LIKE '%a';

-- =========================================================
-- 5. ADDITIONAL AGGREGATE / REPORTING CHALLENGES
-- Run before UPDATE / DELETE to retain the original dataset.
-- =========================================================

-- 5.1 Total number of employees.
SELECT COUNT(*) AS TotalEmployees FROM dbo.Employees;

-- 5.2 Highest and lowest salaries.
SELECT MAX(Salary) AS HighestSalary,
       MIN(Salary) AS LowestSalary
FROM dbo.Employees;

-- 5.3 Average salary.
SELECT AVG(Salary) AS AverageSalary FROM dbo.Employees;

-- 5.4 Total monthly salary expenditure (sum of current salaries).
SELECT SUM(Salary) AS MonthlySalaryExpenditure FROM dbo.Employees;

-- 5.5 Number of employees in each department.
SELECT Department, COUNT(*) AS EmployeeCount
FROM dbo.Employees
GROUP BY Department;

-- 5.6 Average salary of each department.
SELECT Department, AVG(Salary) AS AverageSalary
FROM dbo.Employees
GROUP BY Department;

-- 5.7 Departments having more than two employees.
SELECT Department, COUNT(*) AS EmployeeCount
FROM dbo.Employees
GROUP BY Department
HAVING COUNT(*) > 2;

-- 5.8 Second-highest distinct salary.
SELECT MAX(Salary) AS SecondHighestSalary
FROM dbo.Employees
WHERE Salary < (SELECT MAX(Salary) FROM dbo.Employees);

-- =========================================================
-- 6. UPDATE EXERCISES
-- =========================================================

-- 6.1 Update Rahul's salary to 65000.
UPDATE dbo.Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';

-- 6.2 Increase salary of all IT employees by 10%.
UPDATE dbo.Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

-- 6.3 Change Priya's city to Hyderabad.
UPDATE dbo.Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';

-- 6.4 Transfer Arjun from Sales to Marketing.
UPDATE dbo.Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';

-- 6.5 Mark Rohit as inactive.
UPDATE dbo.Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';

-- 6.6 Increase salaries by 5000 for employees earning below 50000.
UPDATE dbo.Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;

-- 6.7 Change Bangalore city values to Bengaluru.
UPDATE dbo.Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';

-- Verify updates.
SELECT * FROM dbo.Employees ORDER BY EmployeeId;

-- =========================================================
-- 7. DELETE EXERCISES
-- CAUTION: These statements permanently remove rows.
-- Run one at a time and inspect the affected rows first.
-- =========================================================

-- 7.1 Delete employee named Neha.
DELETE FROM dbo.Employees
WHERE EmployeeName = 'Neha';

-- 7.2 Delete all inactive employees.
DELETE FROM dbo.Employees
WHERE IsActive = 0;

-- 7.3 Delete employees earning below 45000.
DELETE FROM dbo.Employees
WHERE Salary < 45000;

-- 7.4 Delete employees belonging to Finance.
DELETE FROM dbo.Employees
WHERE Department = 'Finance';

-- Final remaining rows.
SELECT * FROM dbo.Employees ORDER BY EmployeeId;
