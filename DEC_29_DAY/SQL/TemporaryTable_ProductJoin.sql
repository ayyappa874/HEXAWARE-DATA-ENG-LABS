/*
    DAY 02 - TEMPORARY TABLE AND PRODUCT JOIN
    Class pattern: INSERT INTO Sales (...) SELECT ... FROM #SalesData
                   INNER JOIN Products ...
    The temporary table is assumed to have been populated earlier in class.
*/

-- Load staged sales rows into the permanent Sales table.
-- Product price is fetched by joining #SalesData to Products.
INSERT INTO Sales
(
    CustomerId,
    ProductId,
    SaleDate,
    Quantity,
    UnitPrice,
    TotalAmount,
    PaymentMode,
    OrderStatus
)
SELECT
    S.CustomerId,
    S.ProductId,
    S.SaleDate,
    S.Quantity,
    P.Price,
    S.Quantity * P.Price AS TotalAmount,
    S.PaymentMode,
    S.OrderStatus
FROM #SalesData AS S
INNER JOIN Products AS P
    ON S.ProductId = P.ProductId;

-- Verify inserted rows.
SELECT * FROM Sales;

-- Drop the local temporary table after loading.
DROP TABLE #SalesData;
