# SQL SELECT logical processing order (SQL Server)

For a typical SELECT query, the logical processing order is:

1. `FROM` — identify source tables and form joined rows.
2. `ON` — evaluate join matching conditions as part of join processing.
3. `JOIN` — combine matching rows.
4. `WHERE` — filter individual rows.
5. `GROUP BY` — form groups.
6. `HAVING` — filter groups.
7. `SELECT` — calculate and return selected expressions.
8. `DISTINCT` — remove duplicate result rows.
9. `ORDER BY` — sort the output.
10. `TOP` — limit the returned rows in SQL Server (used with ordering when a predictable top set is required).

This is the **logical** processing order, not necessarily the physical order used by the SQL Server execution plan. The optimizer can reorder physical operations while preserving the query's results.

Example:

```sql
SELECT Department, AVG(Salary) AS AverageSalary
FROM dbo.Employees
WHERE IsActive = 1
GROUP BY Department
HAVING AVG(Salary) > 50000
ORDER BY AverageSalary DESC;
```

`WHERE` filters inactive employees before grouping. `HAVING` filters the department groups after the average is calculated. The `SELECT` alias `AverageSalary` can be used by `ORDER BY`, because `ORDER BY` is logically processed after `SELECT`.
