/**
Developer : Samson
Description : Foundation of SQL 
Date : 11\20\2025
Version : 1.0
**/



Select *
From Games

--How to add a new colunm to a table. 
Alter Table Games
Add Position varchar (50) null


Alter Table Games
Drop Column Winner


--How to update record 2000-2008 As winner 
--Update record beyond 20008 as loosers
Update Games 
Set Position = 'Winner'
Where Year <= 2008

Update Games
Set Position = 'Looser'
Where Year > 2008


--3: Show the latest year and other fields in the games table
Select 
Year, 
City,
Position
From Games
Where Year = (
			Select MAX (Year) As LatestYear
			From Games
			)


--4: Show the oldest year and other fields in the games table
Select 
Year, 
City,
Position
From Games
Where Year = (
			Select MIN (Year) As LatestYear
			From Games
			)


--Data Flow Process : building a conditional flow.
--Write a logic that shows winners from 1960 to 1962 as good.
--Winners from 1963 to 1966 As better.
--Winners beyond 1966 as the Best. 
--Anything Else = Bad
--show the result as Category. 

Select *
From Noble

Select
Year,
Subject,
Winner,
Case 
		When Year Between 1960 and 1962 Then 'Good'
		When Year > 1962 and Year <= 1963 Then 'Better'
		When Year > 1966 Then 'Best'
		Else 'Bad'
End As Category
From Noble



--PIVOT : Transpose rows to column
Select * 
From (
		Select 
		[CustomerID], 
		[FirstName], 
		[LastName],
		[Gender],
		[MaritalStatus], 
		[Country]
		From Customer
) As Source
Pivot (Count(Gender)
For Gender In ([Male], [Female])
) As Target

Select * 
From Customer

--Class Work; Create A Pivot that transpose Marital Status from rows to column. 
Select * 
From (
		Select 
		[CustomerID], 
		[FirstName], 
		[LastName],
		[Gender],
		[MaritalStatus], 
		[Country]
		From Customer
) As Bingo
Pivot (Count(MaritalStatus)
For MaritalStatus In ([Single], [Married])
) As Engaged

