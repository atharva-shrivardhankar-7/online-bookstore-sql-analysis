# Online Bookstore Sales Analysis (PostgreSQL)

SQL analysis of a sample online bookstore dataset: 500 books, 500 customers and 500 orders (Dec 2022 to Dec 2024).

## Objective
Answer 20 business questions about sales, customers and inventory using SQL.

## Data model
| Table | Key | Main columns |
|---|---|---|
| books | book_id | title, author, genre, published_year, price, stock |
| customers | customer_id | name, email, phone, city, country |
| orders | order_id | customer_id (FK), book_id (FK), order_date, quantity, total_amount |

`customers 1 ── * orders * ── 1 books`

## Currency
The CSV files are in USD. The SQL scripts convert `price` and `total_amount` to INR at 1 USD = 92.36 INR (mid-market rate, 12 Dec 2026). All findings below are in INR.

## Key findings
- Total revenue: **₹69,85,063.02** from 2,697 books sold.
- **Mystery** is the best-selling genre (504 books); Fiction is the lowest (225).
- Top customer by spend: **Kim Turner** (₹1,29,202.40).
- 139 customers placed 2 or more orders.
- For **30 books**, total ordered quantity is higher than the listed stock, which points to restocking or data-quality checks.

## SQL concepts used
Joins, GROUP BY, HAVING, aggregate functions, subqueries, CTEs, window functions (RANK), COALESCE, constraints (primary and foreign keys).

## How to run
1. Copy the three CSV files to `C:/bookstore/` (or edit the paths in `sql/01_schema_and_load.sql`).
2. In pgAdmin, create a database named `online_bookstore` and open the Query Tool.
3. Run `sql/01_schema_and_load.sql` to create the tables and import the CSV files.
4. Run the queries in `sql/02_analysis_queries.sql`. To see one answer, select that query and run it.

## Files
- `data/` : CSV files
- `sql/01_schema_and_load.sql` : tables, CSV import and INR conversion
- `sql/02_analysis_queries.sql` : 11 basic and 9 advanced queries

- ## Query results
![Query result 1](1.%20query.png)
![Query result 2](2.%20query.png)
![Query result 3](3.%20query.png)
