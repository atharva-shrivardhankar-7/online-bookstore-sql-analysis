-- ONLINE BOOKSTORE SALES ANALYSIS (PostgreSQL)

-- ============================================================
-- BASIC QUERIES
-- ============================================================

-- Q1. Retrieve all books in the "Fiction" genre
SELECT *
FROM books
WHERE genre = 'Fiction'
ORDER BY book_id;

-- Q2. Find books published after the year 1950
SELECT *
FROM books
WHERE published_year > 1950
ORDER BY published_year, book_id;

-- Q3. List all customers from Canada
SELECT *
FROM customers
WHERE country = 'Canada'
ORDER BY customer_id;

-- Q4. Show orders placed in November 2023
SELECT *
FROM orders
WHERE order_date >= DATE '2023-11-01'
  AND order_date <  DATE '2023-12-01'
ORDER BY order_date, order_id;

-- Q5. Retrieve the total stock of books available
SELECT SUM(stock) AS total_stock
FROM books;

-- Q6. Find the details of the most expensive book
SELECT *
FROM books
WHERE price = (SELECT MAX(price) FROM books);

-- Q7. Show all customers who ordered more than 1 quantity of a book
SELECT c.customer_id, c.name, o.order_id, o.book_id, o.quantity
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.quantity > 1
ORDER BY c.customer_id, o.order_id;

-- Q8. Retrieve all orders where the total amount exceeds Rs 1847.20 ($20)
SELECT *
FROM orders
WHERE total_amount > 1847.20
ORDER BY order_id;

-- Q9. List all genres available in the books table
SELECT DISTINCT genre
FROM books
ORDER BY genre;

-- Q10. Find the book with the lowest stock (all ties are shown)
SELECT *
FROM books
WHERE stock = (SELECT MIN(stock) FROM books)
ORDER BY book_id;

-- Q11. Calculate the total revenue generated from all orders
SELECT SUM(total_amount) AS total_revenue
FROM orders;


-- ============================================================
-- ADVANCED QUERIES
-- ============================================================

-- A1. Total number of books sold for each genre
SELECT b.genre, SUM(o.quantity) AS total_books_sold
FROM orders o
JOIN books b ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_books_sold DESC;

-- A2. Average price of books in the "Fantasy" genre
SELECT ROUND(AVG(price), 2) AS avg_fantasy_price
FROM books
WHERE genre = 'Fantasy';

-- A3. Customers who have placed at least 2 orders
SELECT c.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 2
ORDER BY order_count DESC, c.customer_id;

-- A4. Most frequently ordered book (by number of orders, ties included)
WITH book_orders AS (
    SELECT b.book_id, b.title,
           COUNT(*) AS order_count,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM orders o
    JOIN books b ON b.book_id = o.book_id
    GROUP BY b.book_id, b.title
)
SELECT book_id, title, order_count
FROM book_orders
WHERE rnk = 1
ORDER BY book_id;

-- A5. Top 3 most expensive books of the "Fantasy" genre
SELECT book_id, title, author, price
FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC, book_id
LIMIT 3;

-- A6. Total quantity of books sold by each author
SELECT b.author, SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN books b ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_quantity_sold DESC, b.author;

-- A7. Cities of customers who spent over Rs 2770.80 ($30) (total across all their orders)
WITH customer_spend AS (
    SELECT customer_id, SUM(total_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
)
SELECT DISTINCT c.city
FROM customers c
JOIN customer_spend s ON s.customer_id = c.customer_id
WHERE s.total_spent > 2770.80
ORDER BY c.city;

-- A8. Customer who spent the most on orders
SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

-- A9. Stock remaining after fulfilling all orders
--     LEFT JOIN keeps books that were never ordered.
--     A negative value means orders are higher than the listed stock.
SELECT b.book_id, b.title, b.stock,
       COALESCE(SUM(o.quantity), 0)           AS ordered_quantity,
       b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books b
LEFT JOIN orders o ON o.book_id = b.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY b.book_id;
