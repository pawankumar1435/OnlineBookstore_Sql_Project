# 📚Online Bookstore SQL Project

A PostgreSQL-based database project for managing and analysing an online
bookstore. The project creates a relational database, defines tables for
books, customers and orders, loads records from CSV files, and
demonstrates SQL querying techniques through basic and advanced business
questions.

## Project Overview

The database is designed around three core entities:

-   **📗Books** --- book catalogue details, including title, author,
    genre, publication year, price and available stock.
-   **👨🏻Customers** --- customer names and contact/location information.
-   **🧾Orders** --- order date, quantity and total amount, linked to the
    relevant customer and book.

The SQL script includes database and table creation, CSV import
statements, sample data inspection queries, and analytical queries using
filtering, sorting, aggregation, joins, subqueries and grouping.

## Database Schema

### Tables and Columns

  -----------------------------------------------------------------------
  Table                               Columns
  ----------------------------------- -----------------------------------
  `Books`                             `Book_ID` (Primary Key), `Title`,
                                      `Author`, `Genre`,
                                      `Published_Year`, `Price`, `Stock`

  `Customers`                         `Customer_ID` (Primary Key),
                                      `Cust_Name`, `Email`, `Phone`,
                                      `City`, `Country`

  `Orders`                            `Order_ID` (Primary Key),
                                      `Customer_ID` (Foreign Key),
                                      `Book_ID` (Foreign Key),
                                      `Order_Date`, `Quantity`,
                                      `Total_Amount`
  -----------------------------------------------------------------------
  

## ER Diagram of the tables which are used in this data


<img width="1214" height="1446" alt="mermaid-diagram" src="https://github.com/user-attachments/assets/96599bae-867a-4af1-8076-796543c8ccb9" />


### Relationships

-   One customer can be associated with multiple orders.
-   One book can be associated with multiple orders.
-   Each order references one customer and one book.

`Orders.Customer_ID` references `Customers.Customer_ID`, and
`Orders.Book_ID` references `Books.Book_ID`.

## Technologies Used

-   **Database:** PostgreSQL
-   **Language:** SQL
-   **Data import:** CSV using PostgreSQL `COPY`

## Repository Contents

The main project script is:

-   `OnlineBookstore_Project.sql` --- creates the database and tables,
    imports CSV data, and contains the practice and analysis queries.

The SQL script expects three input files:

-   `Books.csv`
-   `Customers.csv`
-   `Orders.csv`

Place these files in an accessible location before running the import
statements.

## Getting Started

### 1. Create the database

Run the database creation statement in the SQL script, or create the
database separately:

``` sql
CREATE DATABASE OnlineBookstore;
```

Connect to the `OnlineBookstore` database before executing the remaining
statements.

### 2. Prepare the CSV files

Ensure that the three CSV files contain headers and columns in the order
expected by the `COPY` statements:

**Books.csv**

``` text
Book_ID,Title,Author,Genre,Published_Year,Price,Stock
```

**Customers.csv**

``` text
Customer_ID,Cust_Name,Email,Phone,City,Country
```

**Orders.csv**

``` text
Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount
```

### 3. Update the file paths

The current SQL script contains local Windows file paths. Replace each
path in the `COPY` statements with the actual location of the
corresponding CSV file.

For example:

``` sql
COPY Books (Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\path\to\Books.csv'
CSV HEADER;
```

PostgreSQL's server-side `COPY` command reads files from the database
server's filesystem and requires appropriate file access permissions. If
you are using the `psql` command-line client and the CSV files are on
your local computer, you can use `\copy` instead.

### 4. Execute the SQL script

Run the script using a PostgreSQL client such as pgAdmin or `psql`.
Execute the database creation first, connect to the new database, and
then run the table creation, data import and query sections.

## SQL Topics Demonstrated

The project contains two query sections - Basic and Advance.

### Basic Queries :

1.  Retrieve books belonging to the Fiction genre.
2.  Find books published after 1950.
3.  List customers from Canada.
4.  Retrieve orders placed in November 2023.
5.  Calculate the total stock of books.
6.  Identify the most expensive book.
7.  Find customers who ordered more than one copy.
8.  Retrieve orders with a total amount greater than \$20.
9.  List distinct book genres.
10. Identify the book with the lowest stock.
11. Calculate total revenue from orders.

### Advanced Queries :

1.  Calculate the number of books sold by genre.
2.  Find the average price of Fantasy books.
3.  Identify customers who have placed at least two orders.
4.  Find the most frequently ordered book.
5.  Retrieve the three most expensive Fantasy books.
6.  Calculate the quantity of books sold by each author.
7.  Identify customer cities associated with orders above \$30.
8.  Find the customer with the highest total order spend.
9.  Calculate stock remaining after accounting for ordered quantities.

## SQL Concepts Used

-   `CREATE DATABASE`, `CREATE TABLE` and `DROP TABLE`
-   Primary keys and foreign key constraints
-   `COPY` for CSV data import
-   `SELECT`, `WHERE`, `DISTINCT`, `ORDER BY` and `LIMIT`
-   Aggregate functions: `SUM()`, `AVG()`, `COUNT()` and `MAX()`
-   `INNER JOIN` and `LEFT JOIN`
-   `GROUP BY` and `HAVING`
-   Subqueries
-   `COALESCE()`

## Purpose

This project demonstrates practical SQL skills through the design of a
small relational database and the use of queries to answer
bookstore-related operational and sales questions. It can serve as a
learning project and a foundation for further database development and
analysis.

------------------------------------------------------------------------

**Author:** Pawan Kumar\
**Database:** PostgreSQL\
**Project:** Online Bookstore SQL Project
