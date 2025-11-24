/**
Developer : Samson
Description : Foundation of SQL/Handling Dups
Date : 11\20\2025
Version : 1.0
**/



---How to Handle Duplicates and Null
--Insert Values into Games.
Insert Into Games
(Year, City)
Values
(1999, 'Sdyney'),
(1994, 'Athens'),
(1998, 'Beijing'),
(2012, 'London')

Select * 
From Games

Update Games 
Set Position = 'Looser'
Where Position Is Null

--How to check for Dup (Group By / Distinct are used to eliminate Dup)
Select 
Year,
City, 
Position,
Count (*) As Dup 
From Games
Group By 
Year,
City, 
Position
Having Count (*) > 1


--Show Unique Record . NOTE: You can't have (,) before From. 
Select Distinct 
Year,
City, 
Position
From Games



--Show Unique Record . NOTE: You can't have (,) before From. 
Select Distinct *
From Games



--SHow Uniques record by using Group By
Select 
Year,
City, 
Position
From Games
Group By 
Year,
City, 
Position
