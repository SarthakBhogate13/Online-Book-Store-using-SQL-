


DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
    Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
);

DROP TABLE IF EXISTS Customer;
CREATE TABLE customer(
    Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone INT,
	City VARCHAR(50),
	Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
    Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customer(Customer_ID),
	Book_ID INT REFERENCES Books(Book_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);

--IMPORT THE CSV DATA INTO SQL 

SELECT*FROM Books;
SELECT*FROM customer;
SELECT*FROM Orders;

--Retrieve all books in the fiction genre
SELECT*FROM Books WHERE Genre='Fiction';

--Find thr book publish after the year 1950
SELECT*FROM Books WHERE published_year>=1950;

--List all of the customers in canada
SELECT*FROM customer WHERE country='Canada';

--Show ordered placed in november 2023
SELECT*FROM Orders WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30';

--Retreive the total stock of the book available
SELECT SUM(stock) AS Total_Stock FROM Books;

--Retrieve the most expensive book
SELECT  MAX(Price) AS Most_Expensive FROM Books;

SELECT*FROM Books ORDER BY Price DESC LIMIT 1;

--Show All customers who orderd more than 1  quantity book
SELECT*FROM Orders WHERE quantity>1;

--Retrieve all orders where the total amount $20
SELECT *FROM Orders WHERE total_amount>20;

--List All Genre avaialble in books table
SELECT DISTINCT Genre FROM Books;

--Find the books with lowest stocks
SELECT*FROM Books ORDER BY Stock ASC LIMIT 100;

--Calculate the total revenue generated from all orders
SELECT SUM(Total_Amount) AS Total_Revenue FROM Orders;