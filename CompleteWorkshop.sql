USE bookstore;
SELECT * FROM books;

-- TIER 1

-- Question 1
SELECT title, price
FROM books
ORDER BY price DESC;

-- Question 2
SELECT title, publication_year
FROM books
WHERE publication_year > 2000;

-- Question 3
SELECT *
FROM customers
WHERE country = 'USA';

-- Question 4 
SELECT DISTINCT country
FROM customers;

-- Question 5 
SELECT title, price
FROM books
ORDER BY price ASC
LIMIT 5;

-- Question 6
SELECT title
FROM books
WHERE title LIKE '%Foundation%';

-- Question 7
SELECT *
FROM books
WHERE stock_quantity = 0;

-- Tier 2

-- Question 8
SELECT COUNT(*) AS total_books
FROM books;

-- Question 9
SELECT ROUND(AVG(price), 2) AS average_price
FROM books;

-- Question 10
SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price
FROM books;

-- Question 11
SELECT genre_id, COUNT(*) AS book_count
FROM books
GROUP BY genre_id;

-- Question 12
SELECT genre_id, SUM(stock_quantity) AS total_stock
FROM books
GROUP BY genre_id;

-- Question 13
SELECT genre_id, COUNT(*) AS book_count
FROM books
GROUP BY genre_id
HAVING COUNT(*) > 3;

-- Question 14
SELECT `status`, COUNT(order_id) AS order_count
FROM orders
GROUP BY `status`;

-- Tier 3

-- Question 15
SELECT books.title, CONCAT(authors.first_name, ' ', authors.last_name) AS author_name
FROM books
INNER JOIN authors ON books.author_id = authors.author_id;

-- Question 16
SELECT books.title, genres.name AS genre_name
FROM books
INNER JOIN genres ON books.genre_id = genres.genre_id;

-- Question 17
SELECT orders.order_id, orders.order_date, CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id;

-- Question 18
SELECT books.title, order_items.quantity, order_items.unit_price
FROM order_items
INNER JOIN books ON order_items.book_id = books.book_id;

-- Question 19
SELECT CONCAT(authors.first_name, ' ', authors.last_name) AS author_name, 
COUNT(books.book_id) AS book_count
FROM authors
LEFT JOIN books ON authors.author_id = books.author_id
GROUP BY authors.author_id, authors.first_name, authors.last_name;

-- Question 20
SELECT CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name, 
COUNT(orders.order_id) AS order_count
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name;

-- Question 21
SELECT books.title, ROUND(AVG(reviews.rating), 1) AS average_rating
FROM books
INNER JOIN reviews ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.title;

-- TIER 4

-- Question 22
SELECT title, price
FROM books
WHERE price > (SELECT AVG(price) FROM books);

-- Question 23
SELECT title
FROM books
WHERE book_id NOT IN (SELECT book_id FROM order_items);

-- Question 24
SELECT CONCAT(first_name, ' ', last_name) AS customer_name
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- Question 25
SELECT books.title, COUNT(reviews.review_id) AS review_count
FROM books
INNER JOIN reviews ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.title
ORDER BY review_count DESC
LIMIT 1;

-- TIER 5

-- Question 26
SELECT books.title, SUM(order_items.quantity) AS total_copies
FROM books
INNER JOIN order_items ON books.book_id = order_items.book_id
GROUP BY books.book_id, books.title
ORDER BY total_copies DESC
LIMIT 1;

-- Question 27
SELECT genres.name AS genre_name, 
SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM order_items
INNER JOIN books ON order_items.book_id = books.book_id
INNER JOIN genres ON books.genre_id = genres.genre_id
GROUP BY genres.genre_id, genres.name
ORDER BY total_revenue DESC;

-- Question 28
SELECT CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name, 
SUM(order_items.quantity * order_items.unit_price) AS total_spent
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
LEFT JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name
ORDER BY total_spent DESC;

-- Question 29
SELECT CONCAT(authors.first_name, ' ', authors.last_name) AS author_name, 
ROUND(AVG(reviews.rating), 2) AS average_rating
FROM authors
INNER JOIN books ON authors.author_id = books.author_id
INNER JOIN reviews ON books.book_id = reviews.book_id
GROUP BY authors.author_id, authors.first_name, authors.last_name
ORDER BY average_rating DESC
LIMIT 1;

-- Question 30
SELECT genres.name AS genre_name, books.title, books.price
FROM books
INNER JOIN genres ON books.genre_id = genres.genre_id
WHERE books.price = (SELECT MAX(b2.price)
					 FROM books b2
					 WHERE b2.genre_id = books.genre_id);
 