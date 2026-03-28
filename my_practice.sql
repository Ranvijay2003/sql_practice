--git clone https://github.com/Ranvijay2003/sql_practice.git
-- write any comments
Select Query: Retreive any information from a table.

Select [column_names] from table_name;

create database w3schools;
use w3schools;
CREATE TABLE Customers (
    CustomerID int NOT NULL PRIMARY KEY AUTO_INCREMENT, -- Note: AUTOINCREMENT syntax may vary by SQL dialect
    CustomerName varchar(255),
    ContactName varchar(255),
    Address varchar(255),
    City varchar(255),
    PostalCode varchar(255),
    Country varchar(255)
);

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES 
    ('Alfreds Futterkiste', 'Maria Anders', 'Obere Str. 57', 'Berlin', '12209', 'Germany'),
    ('Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Avda. de la Constitución 2222', 'México D.F.', '05021', 'Mexico'),
    ('Antonio Moreno Taquería', 'Antonio Moreno', 'Mataderos 2312', 'México D.F.', '05023', 'Mexico'),
    ('Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
    ('Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
    ('Warmawa', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
    ('Bolido Comidas rapidas', 'Martin Sommer', 'C/ Araquil, 67', 'Madrid', '28023', 'Spain'),
    ('Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
    ('White Clover Markets', 'Karl Jablonski', '305 - 14th Ave. S. Suite 3B', 'Seattle', '98128', 'USA'),
    ('Wilman Kala', 'Matti Karttunen', 'Keskuskatu 45', 'Helsinki', '21240', 'Finland'),
    ('Wolski', 'Zbyszek', 'ul. Filtrowa 68', 'Walla', '01-012', 'Poland');

Syntax
SELECT column1, column2, ...
FROM table_name;

select * from customers; --select everything(all columns) that are present in customer tables

SELECT CustomerName, City FROM Customers; --select only CustomerName and City from customer tables

--DISTINCT--
SELECT DISTINCT column1, column2, ...
FROM table_name;

SELECT DISTINCT country from customers; --select all unique country from customer table

select count(distinct country) from customers; -- count the number of unique country
--7

select count(*) as total_rows from customers; -- added alias to the count result column
--11

SELECT Count(*) AS DistinctCountries
FROM (SELECT DISTINCT Country FROM Customers);

--WHERE--
Syntax
SELECT column1, column2, ...
FROM table_name
WHERE condition;

SELECT * FROM Customers
WHERE Country = 'Mexico';-- select all column from table where country is Mexico
-- only two records selected

SELECT * FROM Customers
WHERE CustomerID != 1; --select all rows where customer id is not equal to 1

SELECT * FROM Customers
WHERE CustomerID <> 1; --select all rows where customer id is not equal to 1

SELECT * FROM Customers
WHERE CustomerID >= 5 and CustomerID<=10;

SELECT * FROM Customers
WHERE CustomerID between 5 and 10;-- between is inclusive and it will return all customers whose id is greater than and equal to 5 and leass than and equal to 10