# Day 02 — Class Notes and Screenshot References

**Training date:** 29 December 2026  
**Subject:** SQL Server / Data Engineering practicals

These notes combine the Day 02 class screenshots and the SQL practice files supplied for this day. The screenshots are retained below so the notes preserve the visual examples shown in class.

## 1. Temporary table and product join

A local temporary table in SQL Server begins with `#`. It is used to hold temporary data during the current session.

In the class example:
1. Sales rows are stored in `#SalesData`.
2. `#SalesData` is joined with `Products` using `ProductId`.
3. `Products.Price` supplies the product price.
4. `Quantity * Price` calculates the total amount.
5. `DROP TABLE #SalesData` removes the temporary table after use.

**Main SQL pattern:**

```sql
INSERT INTO Sales
(
    CustomerId, ProductId, SaleDate, Quantity,
    UnitPrice, TotalAmount, PaymentMode, OrderStatus
)
SELECT
    S.CustomerId,
    S.ProductId,
    S.SaleDate,
    S.Quantity,
    P.Price,
    S.Quantity * P.Price,
    S.PaymentMode,
    S.OrderStatus
FROM #SalesData AS S
INNER JOIN Products AS P
    ON S.ProductId = P.ProductId;

DROP TABLE #SalesData;
```

![Temporary table and product join from class](images/01-Temporary-Table-Product-Join.webp)

## 2. LibraryDB sample data output

The screenshot shows the `Books` table after inserting the LibraryDB sample data. It includes `BookId`, `BookTitle`, `AuthorId`, `Category`, `Price` and `AvailableCopies`.

The sample contains 12 books. It is useful for checking the results of the LibraryDB SELECT, JOIN, GROUP BY, HAVING and subquery exercises.

![LibraryDB Books sample output](images/02-Library-Books-Sample-Output.webp)

## 3. Data reconciliation

**Data reconciliation** checks whether data transferred from a source system to a destination system or data warehouse is accurate and complete.

Typical flow:
1. Read data from the source database.
2. Transfer and transform it through the ETL process.
3. Load it into the data warehouse.
4. Compare source and destination data.
5. If values match, the check succeeds.
6. If differences exist, investigate missing records or mismatched values.

Common checks include:
- Row counts
- Total amounts and other aggregate values
- Missing records
- Duplicate records
- Column-level value mismatches

![Data reconciliation flow shown in class](images/04-Data-Reconciliation-Flow.webp)

## 4. Slowly Changing Dimensions (SCD)

SCD techniques manage changes to dimension attributes over time, such as a customer's city or address.

### SCD Type 1 — overwrite

- The existing attribute value is overwritten.
- Previous values are not retained.
- Suitable when historical tracking is not required.

Example: a customer's city changes from Bangalore to Delhi. The existing row is updated to Delhi.

![SCD Type 1 example shown in class](images/06-SCD-Type-1-Example.webp)

### SCD Type 2 — preserve history

- The old record is retained.
- A new row is inserted when a tracked attribute changes.
- A surrogate key distinguishes each version.
- Effective start and end dates track the validity period.
- An `IsCurrent` flag identifies the latest record.

Example from the class screenshot:

| CustomerKey | CustomerId | City | StartDate | EndDate | IsCurrent |
|---:|---:|---|---|---|---:|
| 1 | 1 | Delhi | 2026-01-01 | 2026-12-28 | 0 |
| 6 | 1 | Mumbai | 2026-12-28 | NULL | 1 |

The customer business ID remains the same, but a new dimension row and surrogate key represent the changed city.

![SCD Type 2 example shown in class](images/05-SCD-Type-2-Example.webp)

## 5. Shared image that is not part of the SQL lesson

One of the supplied screenshots is a general graphic about ChatGPT users and brain scans. It does not demonstrate a Day 02 SQL or data-engineering concept, so it is preserved separately for completeness but is not treated as a class topic or factual training material.

![Unrelated graphic supplied with the class screenshots](images/03-Unrelated-Shared-Graphic.webp)

## 6. Day 02 SQL practice files

The `SQL/` folder contains the structured exercise scripts prepared from the Day 02 PDFs and the original SQL files supplied in this conversation.

- `LibraryDB_Exercise.sql` — Library Management System table creation, sample data, SELECT queries, joins, aggregates, challenges and DML.
- `StudentMarks_Exercises.sql` — student/course joins, subqueries, ranking functions and index scan/seek practice.
- `TemporaryTable_ProductJoin.sql` — focused temporary-table and product-join example.
- `Original_Class_Files/` — original supplied SQL practice files retained as source references.

## 7. Important execution reminders

- Run database/table setup and sample inserts only once on a fresh practice database.
- Run SQL scripts in sections and check the Results and Messages tabs in SSMS.
- Review `UPDATE` and `DELETE` statements before executing them.
- Foreign keys can prevent deleting parent records that are still referenced by child records.
- A temporary table beginning with `#` is scoped to the SQL Server session.
- SCD Type 1 overwrites; SCD Type 2 preserves history.
