/**
Developer : Samson
Description : Foundation of SQL 
Date : 11\13\2025
Version : 1.0
**/




USE [EmadeDev]
GO


--How to create a table
Create Table Noble
(
[Year] int not null, 
[Subject] varchar (50) null,
[Winner] varchar (50) null
)

--How to check the table
Select * 
From Noble

--How to load data to a table
Insert Into Noble
(Year, Subject, Winner)
Values
(1960, 'Economics', 'Samuel'),
(1961, 'Geography', 'Adedamola'),
(1962, 'Physics', 'Jake'),
(1963, 'Finance', 'Smith'),
(1964, 'Chemistry', 'Liz'),
(1965, 'Math', 'Jackson'),
(1966, 'English', 'David'),
(1967, 'Marketing', 'Isaac'),
(1968, 'Biology', 'Smith'),
(1969, 'Communication', 'ALex'),
(1970, 'Fineart', 'Grace'),
(1971, 'Cybersecurity', 'Desmond'),
(1972, 'Computerscience', 'Sade'),
(1973, 'Engineering', 'Gabriel'),
(1974, 'Accounting', 'Julius'),
(1975, 'French', 'Mark'),
(1976, 'Hisotry', 'Modupe'),
(1977, 'Insurance', 'Ade'),
(1978, 'German', 'Zack'),
(1979, 'Robotics', 'Chan'),
(1980, 'Logistics', 'Kate')


Select *
From Noble

--CRUD= Create, Read(means selecting from a table), Update(update a data in a table, Delete.



--How to upate a table. ******
Update Noble
Set Subject = 'Machine Learning'
Where Subject = 'Robotics'

Select *
From Noble
Where Subject = 'Robotics'


Select *
From Noble
Where Subject = 'Machine Learning'



--How to remove a record from a table
Delete
From Noble
Where Subject = 'Machine Learning'


--Truncate table: Clear records in a table and only keep the structure of the table. 
Truncate Table Noble


--How to reorder or sort data in a table DESC=descending
Select * 
From Noble
Order By Year Desc


--How to create a view(a view is a snapshot of the current state of thing/data).
Create View vwNoble1960s As 
Select * 
From Noble
Where Year < 1970

---How to check or Run a View 
Select * 
From vwNoble1960s


--How to remove a view from a DataBase******
Drop View vmNoble1970s


--CLASS WORK : Write a View that do not show 1960s Record
Create View vmNoble1970s As 
Select *
From Noble
Where Year >= 1970

Select *
From vmNoble1970s


---Equality Sign: <> =, 
--Operators: (In/Not In, Between,And, Or)
Create View vmNoble1960to1965 As 
Select *
From Noble 
Where Year Between 1960 And 1965

Select *
From vmNoble1960to1965

Create View vmNoble1972and1975 AS
Select *
From Noble
Where Year = 1972 or Year = 1975


Select *
From Noble
Where Year In (1972, 1975)


--NOTE: When checking for view table created using the and sign retunred one value only. Operator (Or) best choise(meaning return either T/F stmt)***
Select *
From Noble
Where Year = 1972 or Year = 1975

Create View vmNoble1985and1990 As
Select *
From Noble 
Where Year = 1985 or Year = 1990

Select *
From vmNoble1985and1990

Drop View vmNoble1985and1990

Create View vmNoble1975and1980 As
Select *
From Noble
Where Year = 1975 or Year = 1980

Select *
From vmNoble1975and1980


--DATA FLOW LOGIC: Case Statement
--Classwork: Anyone born in the 60s Baby Boomer and 70s Gen X and 80s is Gen Y
Select
Year, 
Subject,
Winner,
Case
	When Year Between 1960 and 1969 Then 'Baby Boomer'
	WHen Year Between 1970 and 1979 Then 'Gen X'
	When Year Between 1980 and 1989 Then 'Gen Y'
	End As Generation
	From Noble

	--Method 2
Select
Year, 
Subject,
Winner,
Case
	When Year <= 1969 Then 'Baby Boomer'
	WHen Year <= 1979 Then 'Gen X'
	When Year <= 1980 Then 'Gen Y'
	End As Generation
	From Noble

--MEthod 3 (Else stmt introduced)
Select
Year, 
Subject,
Winner,
Case
	When Year <= 1969 Then 'Baby Boomer'
	WHen Year <= 1979 Then 'Gen X'
	Else 'Gen Y'
	End As Generation
	From Noble


	--CLASS WORK: Create a View For Generation Type
	Create View vmGeneration As
	Select
Year, 
Subject,
Winner,
Case
	When Year <= 1969 Then 'Baby Boomer'
	WHen Year <= 1979 Then 'Gen X'
	Else 'Gen Y'
	End As Generation
	From Noble

---CHeck vmGeneration
Select *
From vmGeneration

---CW: Show the # By generation
Select Generation, 
Count (*) As Totalnumberbygeneration
From vmGeneration
Group By Generation

