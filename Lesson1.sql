/**
Developer : Samson
Description : Foundation of SQL 
Date : 11\05\2025
Version : 1.0
**/


--How to create a database
Create Database EmadeDev

--Assignment create 2 data bases EmadeTest and EmadeProd
Create Database EmadeTest


--How to remove a Database
Drop Database EmadeTest
Drop Database EmadePro

Create Database EmadeTest
Create Database EmadeProd


-- How to access a Database
Use EmadeDev


-- How to create a table that you can use inside a database

--Check data in a table
Select *
From Customer

-- Show customer in USA
Select *
From Customer 
Where Country = 'USA'

-- Show customerid 1 3 5
Select *
From Customer
Where CustomerID In (1,3,5)


--Show how many customer we have in the table
Select Count (*) As TotalCustomer
From Customer


--Show the highest ID we have in the table
Select MAX (CustomerID) As HighestCustomerID
From Customer

---Show the lowest ID we have in the table
Select MIN (CustomerID) As HighestCustomerID
From Customer



---ASSIGNMENT 11/04/2025--

---Show the genders that = male
Select *
From Customer
Where Gender = 'Male'


---Show First name = Jerry 
Select *
From Customer 
Where FirstName = 'Jerry'


--Show records of people = single
Select *
From Customer
Where MaritalStatus = 'Single'


-- Create table writing cod