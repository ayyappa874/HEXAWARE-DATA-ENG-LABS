/*
    HEXAWARE DATA ENGINEERING TRAINING - DAY 02
    DATA RECONCILIATION AND SLOWLY CHANGING DIMENSIONS
*/

USE SalesPerformanceDB;
GO

/* 1. DATA RECONCILIATION
   Compare source and warehouse row counts and totals, then find differences. */

CREATE TABLE #SourceSales
(
    SaleId INT,
    TotalAmount DECIMAL(12,2)
);

CREATE TABLE #WarehouseSales
(
    SaleId INT,
    TotalAmount DECIMAL(12,2)
);

INSERT INTO #SourceSales (SaleId, TotalAmount)
VALUES (1, 1000), (2, 2500), (3, 1500);

INSERT INTO #WarehouseSales (SaleId, TotalAmount)
VALUES (1, 1000), (2, 2500), (3, 1400);

-- Compare row counts.
SELECT
    (SELECT COUNT(*) FROM #SourceSales) AS SourceRowCount,
    (SELECT COUNT(*) FROM #WarehouseSales) AS WarehouseRowCount;

-- Compare total sales amounts.
SELECT
    (SELECT SUM(TotalAmount) FROM #SourceSales) AS SourceTotal,
    (SELECT SUM(TotalAmount) FROM #WarehouseSales) AS WarehouseTotal;

-- Identify missing or mismatched rows.
SELECT
    COALESCE(S.SaleId, W.SaleId) AS SaleId,
    S.TotalAmount AS SourceAmount,
    W.TotalAmount AS WarehouseAmount,
    CASE
        WHEN S.SaleId IS NULL THEN 'Missing in Source'
        WHEN W.SaleId IS NULL THEN 'Missing in Warehouse'
        WHEN S.TotalAmount <> W.TotalAmount THEN 'Amount Mismatch'
        ELSE 'Matched'
    END AS ReconciliationStatus
FROM #SourceSales AS S
FULL OUTER JOIN #WarehouseSales AS W
    ON S.SaleId = W.SaleId
WHERE S.SaleId IS NULL
   OR W.SaleId IS NULL
   OR S.TotalAmount <> W.TotalAmount;

DROP TABLE #SourceSales;
DROP TABLE #WarehouseSales;
GO

/* 2. SCD TYPE 1
   Overwrite the old attribute value. History is not retained. */

CREATE TABLE dbo.DimCustomer_Type1
(
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO dbo.DimCustomer_Type1
    (CustomerId, CustomerName, City)
VALUES (1, 'Sameer', 'Bangalore');

-- Customer relocates: overwrite the city.
UPDATE dbo.DimCustomer_Type1
SET City = 'Delhi'
WHERE CustomerId = 1;

SELECT * FROM dbo.DimCustomer_Type1;
GO

/* 3. SCD TYPE 2
   Keep the old version and insert a new current version. */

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

-- Initial customer version.
INSERT INTO dbo.DimCustomer_Type2
    (CustomerId, CustomerName, City, StartDate, EndDate, IsCurrent)
VALUES
    (1, 'Sameer', 'Delhi', '2026-01-01', '2026-12-28', 0),
    (1, 'Sameer', 'Mumbai', '2026-12-28', NULL, 1);

-- View history: one old row and one current row.
SELECT * FROM dbo.DimCustomer_Type2
WHERE CustomerId = 1
ORDER BY StartDate;

-- General SCD Type 2 change pattern for a later customer update:
-- 1) expire the current row
-- 2) insert the new version
-- Example below is commented because the screenshot's sample already
-- contains the Delhi and Mumbai versions above.

/*
BEGIN TRANSACTION;

UPDATE dbo.DimCustomer_Type2
SET EndDate = '2027-01-15',
    IsCurrent = 0
WHERE CustomerId = 1
  AND IsCurrent = 1;

INSERT INTO dbo.DimCustomer_Type2
    (CustomerId, CustomerName, City, StartDate, EndDate, IsCurrent)
VALUES
    (1, 'Sameer', 'Chennai', '2027-01-15', NULL, 1);

COMMIT TRANSACTION;
*/

SELECT * FROM dbo.DimCustomer_Type2
WHERE CustomerId = 1
ORDER BY StartDate;
