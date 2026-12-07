-- Create Database 

CREATE DATABASE OnlineBookstore;


--Create Tables 

DROP TABLE IF EXISTS Books;

CREATE TABLE IF NOT EXISTS Books (
	Book_ID int	PRIMARY KEY,
	Title VARCHAR (100),	
	Author VARCHAR (100),	
	Genre VARCHAR (50),	
	Published_Year INT,	
	Price NUMERIC (7,2),	
	Stock INT
);


DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
	Customer_ID	INT	PRIMARY KEY,
	Cust_Name VARCHAR (100),	
	Email VARCHAR (100),	
	Phone VARCHAR (15),	
	City VARCHAR (50),	
	Country	VARCHAR (100)	
);

DROP TABLE IF EXISTS Orders;

CREATE TABLE IF NOT EXISTS Orders(
	Order_ID INT PRIMARY KEY,
	Customer_ID	INT REFERENCES Customers(Customer_ID),	
	Book_ID	INT REFERENCES Books(Book_ID),	
	Order_Date DATE,	
	Quantity INT,	
	Total_Amount NUMERIC(7,2)	
);


-- Import data into Books tables from csv file

COPY Books (Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\Users\apmgi\Desktop\pawan files\All Excel Practice Files\Books.csv'
CSV HEADER;


-- Import data into Customers table from csv file

COPY Customers (Customer_ID, Cust_Name, Email, Phone, City, Country)
FROM 'C:\Users\apmgi\Desktop\pawan files\All Excel Practice Files\Customers.csv'
CSV HEADER;


-- Import data into Orders table from csv file

COPY Orders (Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\Users\apmgi\Desktop\pawan files\All Excel Practice Files\Orders.csv'
CSV HEADER;

-----------------------------------------

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-------------------------------------------
--Basic Queries :-
-------------------------------------------


--1) Retrieve all books in the "Fiction" genre

SELECT title, genre FROM Books
WHERE genre = 'Fiction';


--2) Find books published after the year 1950

SELECT title, published_year FROM Books
WHERE published_year>1950;


--3) List all customers from the Canada

SELECT cust_name, country
FROM Customers
WHERE country = 'Canada';


--4) Show orders placed in November 2023

SELECT *
FROM Orders
WHERE order_date >= '2023-11-01'
  AND order_date < '2023-12-01';


--5) Retrieve the total stock of books available

SELECT SUM(stock) AS total_stocks
FROM Books;


--6) Find the details of the most expensive book

SELECT * FROM Books
ORDER BY price DESC
LIMIT 1; 

    -- OR ----

SELECT * FROM Books
WHERE price = (SELECT MAX(price) FROM Books);


--7) Show all customers who ordered more than 1 quantity of a book

SELECT c.cust_name, o.quantity
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.quantity>1;


--8) Retrieve all orders where the total amount exceeds $20

SELECT * FROM Orders
WHERE Total_Amount>20;


--9) List all genres available in the Books table

SELECT DISTINCT(genre) FROM Books;


--10) Find the book with the lowest stock

SELECT * FROM Books
ORDER BY stock
LIMIT 1;


--11) Calculate the total revenue generated from all orders

SELECT sum(total_amount) AS total_revenue
FROM Orders;


-----------------------------------------

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


------------------------------------------
-- Advance Queries :- 
------------------------------------------


-- 1) Retrieve the total number of books sold for each genre

SELECT b.genre, SUM(o.quantity) AS total_books_sold
FROM Orders o
JOIN Books b
ON b.book_id = o.book_id
GROUP BY b.genre;


-- 2) Find the average price of books in the "Fantasy" genre

SELECT AVG(price) AS Avg_price
FROM Books
WHERE genre = 'Fantasy';

	   -- OR

SELECT genre, AVG(price) AS Avg_price
FROM Books
WHERE genre = 'Fantasy'
GROUP BY genre;


-- 3) List customers who have placed at least 2 orders

SELECT o.customer_id, c.cust_name, COUNT(o.order_id) AS order_count
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.cust_name
HAVING COUNT(o.order_id)>=2;


-- 4) Find the most frequently ordered book

SELECT b.title, o.book_id, COUNT(o.order_id) AS order_count
FROM Orders o
JOIN Books b
ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY order_count DESC
LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre 

SELECT title, genre, price FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author

SELECT b.author, SUM(o.quantity) AS total_books_sold
FROM Orders o
JOIN Books b
ON b.book_id = o.book_id
GROUP BY b.author;


-- 7) List the cities where customers who spent over $30 are located

SELECT DISTINCT(c.city), o.total_amount
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
WHERE o.total_amount>30;


-- 8) Find the customer who spent the most on orders

SELECT c.cust_name, SUM(o.total_amount) AS cust_spent
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
GROUP BY c.cust_name
ORDER BY cust_spent DESC
LIMIT 1; 


-- 9) Calculate the stock remaining after fulfilling all order

SELECT
    b.book_id,
    b.title,
    b.stock AS Initial_Stock,
    COALESCE(SUM(o.quantity), 0) AS Order_Quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o
    ON o.book_id = b.book_id
GROUP BY b.book_id;
