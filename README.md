Hexaware Data Engineering Training Labs
A practical, day-by-day record of my Hexaware Data Engineering
training. This repository contains class notes, SQL scripts, hands-on
exercises, explanations, and screenshots of work completed during
training.

The goal is to maintain a clear, reproducible learning portfolio that
demonstrates both the concepts studied and the practical work performed.
Repository overview
  Item                                Details
  Training                            Hexaware -- Data Engineering

  Repository                          HEXAWARE-DATA-ENG-LABS

  Primary SQL environment             Microsoft SQL Server

  SQL client                          SQL Server Management Studio (SSMS)

  Documentation                       Markdown
Organisation                        One folder for each training day
Training log
Day 01 --- 28 December 2026
Topics: SQL foundations, Employee Management System, and
introductory domain modelling.

Work documented: - Class and object fundamentals. - Inheritance (is-a)
and composition (has-a) relationships. - Domain-driven modelling
concepts, entities, and attributes. - SQL Server database and table
creation. - Employee table design, primary key, and employee
attributes. - T-SQL practice using INSERT, SELECT, UPDATE, and
DELETE. - Filtering, sorting, grouping, and aggregate/reporting
queries. - Common SQL logical query processing order. - SSMS execution
evidence and table-design screenshots.

Day 01 files:
[Open Day 01 – SQL Foundations and Domain Modeling](days/2026-12-28-day-01-sql-foundations-and-domain-modeling/)
Repository structure
HEXAWARE-DATA-ENG-LABS/
│
├── README.md
│
└── days/
    └── 2026-12-28-day-01-sql-foundations-and-domain-modeling/
        ├── README.md
        ├── sql/
        │   └── employee_management_system.sql
        ├── notes/
        │   └── sql-query-processing-order.md
        └── evidence/
            ├── README.md
            ├── employees-table-structure.webp
            ├── class-notes-relationships.webp
            ├── class-notes-domain-and-entities.webp
            ├── ssms-employees-table-design.png
            ├── ssms-query-results-1.webp
            └── ssms-query-results-2.webp
Each daily folder is intended to include: - A README.md describing the
date, objectives, concepts, practical work, and execution
instructions. - A sql/ or relevant technology folder containing
runnable exercise files. - A notes/ folder for concise explanations
and reference material. - An evidence/ folder for genuine screenshots
and a short evidence index.
Running the SQL exercises in SSMS
For the Day 01 SQL exercise:
1. Install and open Microsoft SQL Server Management Studio.
2. Connect to your local SQL Server instance.
3. Open the Day 01 script:
   days/2026-12-28-day-01-sql-foundations-and-domain-modeling/sql/employee_management_system.sql
4. Read the section comments and execute the database/table setup and
   data insertion sections first.
5. Run the SELECT exercises and inspect the Results pane.
6. Run UPDATE and DELETE exercises only when ready, because they
   modify stored data.
7. Verify changes with appropriate SELECT statements.
Important: Run the read-only SELECT exercises before the
UPDATE and DELETE sections if you want to inspect the original
sample data. Use a practice database and review destructive statements
before execution.

Documentation and evidence standards
To keep this repository accurate and useful:
- Record the actual training date separately from the date a
  screenshot was captured.
- Include only work that was studied, attempted, or completed.
- Keep SQL scripts readable, logically sectioned, and commented where
  helpful.
- Explain the purpose of important queries and database objects.
- Preserve genuine screenshots; do not present illustrative images as
  execution evidence.
- Do not claim that a query ran successfully unless its execution was
  verified.
- Avoid uploading passwords, access tokens, personal information, or
  confidential company/training material.
- Add new work in a dated daily folder rather than mixing unrelated
  exercises.
Skills being documented
This repository will grow as the training progresses. Depending on the
topics covered, the learning log may include:
- SQL and relational database fundamentals
- T-SQL and SQL Server Management Studio
- Database and table design
- Data manipulation and querying
- Joins, subqueries, CTEs, and window functions
- Data cleaning and transformation
- ETL and data pipeline concepts
- Python for data engineering
- Data warehousing and related tools
Only topics actually covered or practised will be added to the relevant
daily log.
Progress
- [x] Day 01 --- 28 December 2026: SQL foundations and domain
  modelling documented
- [ ] Day 02 --- Add after the day's training work is provided
- [ ] Day 03 --- Add after the day's training work is provided
Maintained as a learning portfolio for Hexaware Data Engineering
training.
