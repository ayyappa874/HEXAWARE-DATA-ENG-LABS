/*
    Day 02 - Temporary table and product join example
    The screenshot shows a query that reads from #SalesData, joins Products,
    calculates Quantity * Price, and then drops the temporary table.
    This is a runnable pattern only when the named source tables/columns exist.
*/
-- Example structure; adjust columns and source SELECT to match your actual database.
CREATE TABLE #SalesData
(
    CustomerId INT,
    ProductId INT,
    SaleDate DATE,
    Quantity INT,
    PaymentMode VARCHAR(30),
    OrderStatus VARCHAR(30)
);

-- Insert or SELECT source sales rows into #SalesData before running the join.
-- Example:
-- INSERT INTO #SalesData (CustomerId, ProductId, SaleDate, Quantity, PaymentMode, OrderStatus)
-- SELECT CustomerId, ProductId, SaleDate, Quantity, PaymentMode, OrderStatus
-- FROM dbo.Sales;

-- Expected Products columns: ProductId, Price.
-- SELECT S.CustomerId, S.ProductId, S.SaleDate, S.Quantity,
--        P.Price, S.Quantity * P.Price AS CalculatedAmount,
--        S.PaymentMode, S.OrderStatus
-- FROM #SalesData AS S
-- INNER JOIN dbo.Products AS P ON P.ProductId = S.ProductId;

-- DROP TABLE #SalesData;
