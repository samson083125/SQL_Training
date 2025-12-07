/**
Developer : Samson
Description : Foundation of SQL 
Date : 12\04\2025
Version : 1.0
**/

---lesson UNION and UNION ALL : Union join things. combine data from two or more tables. 
---Union: eliminate dups from tables. Table A: 1,2,3,4,5 Table B: 1,2,3,4,5,6,7: Union= 1,2,3,4,5,6,7(took out the dups/common Values)
---Union All: Oposite of Union. includes all dups

Drop Table if Exists TableA
Create Table TableA
(
ID int Not Null
)
Insert Into TableA
Values
(1),
(2),
(3),
(4)

Drop Table if Exists TableB
Create Table TableB
(
ID int Not Null
)
Insert Into TableB
Values
(3),
(4),
(9),
(10)


Select * 
From TableA

Select * 
From TableB

--Union: data type must be thesame int to int and not int  to varchar In both tables **interview questions 
Select ID
From TableA
Union 
Select ID 
From TableB


--Union All: includes dups.
Select ID
From TableA
Union All 
Select ID 
From TableB



--How to know which record belong to which. 

Select 'TableA' As Tbl, ID
From TableA
Union 
Select 'TableB' As Tbl, ID 
From TableB


Select 'TableA' As Tbl, ID
From TableA
Union All
Select 'TableB' As Tbl, ID 
From TableB


--Except: exclude:
Select 'TableA' As Tbl, ID
From TableA
Except 
Select 'TableB' As Tbl, ID 
From TableB



---Intersect: where a table meets another table.
Select ID
From TableA
Intersect
Select ID 
From TableB




--Temporary Tables: 3 types 
--E/**How to create a temporary table, There are Two TYPE OF TEMPORARY TABLE
--one is Global and one is Local**/
--Global: accessible to other sections 
Create Table PET
(
PetID int not null,
PetName Varchar (50) null,
PetPhone int null
)
Insert into Pet
(PetID,PetName, PetPhone)
Values
(1,'Bingo', 1111111),
(2,'Jack', 2222222) ,
(3, 'Peggy', 3333333), 
(4, 'Rocky', 4444444),
(5, 'Chico', 5555555)


Select *
From PET

--Creating a new Local Temporary Table: NOte: one # sign = Local Temp Tbl
Select * 
Into #Pet
From PET

Select *
From #Pet



--Creating a new Global Temporary Table: NOte: one ## sign = Global Temp Tbl
Select * 
Into ##Pet
From PET

Select *
From ##Pet

Drop Table if Exists #Pet
Drop Table if Exists ##Pet


----3rd Table is called CTE: Common Table Expression
With SamPet As
(
Select * 
From Pet
Where PetID = 1
)

Select * 
From SamPet
