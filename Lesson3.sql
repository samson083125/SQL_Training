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


