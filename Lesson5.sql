/**
Developer : Samson
Description : Loading Walmart Data. 
Date : 11\20\2025
Version : 1.0
**/



---ETL : Loading Walmart Data From Kaggle Using Import Utility
--Source : https://www.kaggle.com/datasets/mikhail1681/walmart-sales
Select *
From Walmart_Sales

--How many record in the Table
Select Count (*) As TotalRecord
From Walmart_Sales

--Show Unique Store by ID
Select Distinct Store
From Walmart_Sales


--Sort the Store ID from Lowest to Highest  NOTE: If you dont put Asc it will assume as lowest to highest
Select Distinct Store
From Walmart_Sales
Order By Store Asc



--Sort the Store ID from Highest to lowest
Select Distinct Store
From Walmart_Sales
Order By Store Desc