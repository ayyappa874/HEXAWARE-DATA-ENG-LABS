/*
    DAY 02 - SLOWLY CHANGING DIMENSIONS
    Type 1 overwrites the existing attribute value (no history).
    Type 2 expires the old row and inserts a new current row (history kept).
*/

-- SCD TYPE 1: overwrite city in the existing row.
CREATE TABLE dbo.DimCustomer_Type1
(
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO dbo.DimCustomer_Type1
VALUES (1, 'Sameer', 'Bangalore');

-- Customer relocates: old city is overwritten.
UPDATE dbo.DimCustomer_Type1
SET City = 'Delhi'
WHERE CustomerId = 1;

SELECT * FROM dbo.DimCustomer_Type1;
-- Only the latest city (Delhi) remains.


-- SCD TYPE 2: retain old and new versions as separate rows.
CREATE TABLE dbo.DimCustomer_Type2
(
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    StartDate DATE NOT NULL,
    EndDate DATE NULL,
    IsCurrent BIT NOT NULL
);

INSERT INTO dbo.DimCustomer_Type2
    (CustomerId, CustomerName, City, StartDate, EndDate, IsCurrent)
VALUES
    (1, 'Sameer', 'Delhi', '2026-01-01', '2026-12-28', 0),
    (1, 'Sameer', 'Mumbai', '2026-12-28', NULL, 1);

SELECT * FROM dbo.DimCustomer_Type2
WHERE CustomerId = 1
ORDER BY StartDate;
-- The earlier Delhi row is retained; Mumbai is the current row.
