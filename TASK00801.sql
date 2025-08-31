CREATE DATABASE TASK0082
GO

USE TASK0082
GO

CREATE SCHEMA TASK00802
GO

--1. Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
CREATE TABLE employees (
    id INT,
    name varchar(50),
    Salary decimal
)

--2.Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE employees
ADD department VARCHAR(50)

--3.Remove the "Salary" column from the "Employees" table.
ALTER TABLE employees
DROP column Salary;

--4.Rename the "Department" column in the "Employees" table to "DeptName".
EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN';

--5.Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE Projects (
    ProjectID INT,
    ProjectName VARCHAR(50)
)

--6.Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE employees
ADD CONSTRAINT employees PRIMARY KEY id

--7.Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE employees
ADD CONSTRAINT employees unique name

--8.Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(50),
    Status VARCHAR(50)
)

--9.Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE customers
ADD CONSTRAINT customers unique(FirstName)

ALTER TABLE customers
ADD CONSTRAINT customers unique(LastName)

--10.Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE orders (
    OrderID INT,
    CustomerID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL
)

--11.Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero
ALTER TABLE orders
ADD CONSTRAINT totalamount CHECK TotalAmount > 0;

--12.Create a schema named "Sales" and move the "Orders" table into this schema.
CREATE SCHEMA sales
GO

ALTER SCHEMA sales
TRANSFER orders

--13.Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'sales.orders', 'SalesOrders';
