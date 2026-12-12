-- ONLINE BOOKSTORE SALES ANALYSIS (PostgreSQL)

-- ============================================================
-- PART 1: TABLES
-- ============================================================
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS customers;

CREATE TABLE books (
    book_id        INT PRIMARY KEY,
    title          VARCHAR(150)  NOT NULL,
    author         VARCHAR(100)  NOT NULL,
    genre          VARCHAR(50)   NOT NULL,
    published_year INT,
    price          NUMERIC(10,2) NOT NULL,
    stock          INT           NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(150),
    phone       VARCHAR(20),
    city        VARCHAR(100),
    country     VARCHAR(100)
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT  NOT NULL REFERENCES customers(customer_id),
    book_id      INT  NOT NULL REFERENCES books(book_id),
    order_date   DATE NOT NULL,
    quantity     INT  NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL
);

-- ============================================================
-- PART 2: IMPORT DATA FROM CSV FILES
-- ============================================================
-- Keep the 3 CSV files in C:/bookstore/ (or change the path below).

COPY books (book_id, title, author, genre, published_year, price, stock)
FROM 'C:/bookstore/Books.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY customers (customer_id, name, email, phone, city, country)
FROM 'C:/bookstore/Customers.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY orders (order_id, customer_id, book_id, order_date, quantity, total_amount)
FROM 'C:/bookstore/Orders.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- Convert USD amounts in the source data to INR
-- Rate: 1 USD = 92.36 INR (mid-market, 12 Dec 2026)
UPDATE books  SET price        = ROUND(price * 92.36, 2);
UPDATE orders SET total_amount = ROUND(total_amount * 92.36, 2);
