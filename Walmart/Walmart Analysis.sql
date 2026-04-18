--All records from the dataset
SELECT * FROM walmart;

--Number of unique users in the dataset.
SELECT DISTINCT COUNT(User_ID) FROM walmart
SELECT DISTINCT User_ID FROM walmart ORDER BY User_ID
 
--Total number of purchases made.
SELECT SUM(Purchase) FROM walmart

--All distinct product categories available.
SELECT DISTINCT Product_Category 
FROM walmart
ORDER BY Product_Category


--Total purchase amount for each city category.
SELECT City_Category, SUM(Purchase) AS Total_Purchase 
FROM walmart 
GROUP BY City_Category 
ORDER BY City_Category

--All users who are married (Marital_Status = 1).
SELECT User_ID AS Married_Users 
FROM walmart 
WHERE Marital_Status = '1' 
ORDER BY User_ID

--Top 5 most purchased product categories based on total Purchase.
SELECT TOP 5 Product_Category AS Top_5_Categories,SUM(Purchase) AS Total_Purchase 
FROM walmart 
GROUP BY Product_Category 
ORDER BY Total_Purchase DESC

--All users aged between 25 and 35 who made a purchase above 10,000.
SELECT User_ID,Age AS Age_Bracket,Purchase 
FROM walmart 
WHERE Age = '26-35' AND Purchase>10000 
ORDER BY User_ID

SELECT User_ID,Age AS Age_Bracket,SUM(Purchase) AS Total_Purchase 
FROM walmart 
WHERE Age = '26-35' 
GROUP BY User_ID,Age 
HAVING SUM(Purchase)>10000 
ORDER BY User_ID


--Number of users from each City_Category.
SELECT City_Category,COUNT(User_ID) AS Number_Of_Users 
FROM walmart 
GROUP BY City_Category 
ORDER BY Number_Of_Users

--Average purchase amount per occupation.
SELECT Occupation,AVG(Purchase) AS Average_Purchase_Amount 
FROM walmart 
GROUP BY Occupation 
ORDER BY Occupation


--Rank of users based on their total purchase value using RANK().
SELECT User_ID, SUM(Purchase) AS Total_Purchase_Value 
FROM walmart GROUP BY User_ID 
ORDER BY Total_Purchase_Value DESC

SELECT User_ID, SUM(Purchase) AS Total_Purchase_Value, 
RANK() OVER (ORDER BY SUM(Purchase) DESC) as Rank  
FROM walmart 
GROUP BY User_ID

--User who has spent the most (MAX(Purchase)) in each City_Category.
SELECT *FROM
(SELECT User_ID, City_Category, SUM(Purchase) AS Total_Purchase,
RANK() OVER (PARTITION BY City_Category ORDER BY SUM(Purchase) DESC) AS Rank
FROM walmart
GROUP BY User_ID, City_Category) AS UCTR 
WHERE Rank = 1


--Top 3 highest spending users per city.
SELECT *FROM 
(SELECT User_ID, City_Category, SUM(Purchase) AS Total_Purchase,
RANK() OVER (PARTITION BY City_Category ORDER BY SUM(Purchase) DESC) AS Rank
FROM walmart
GROUP BY User_ID, City_Category) AS HighestSpendingUsersOverall 
WHERE Rank <=3
 
--Average purchase per age group.
SELECT Age AS Age_Group, AVG(Purchase) AS Average_Purchase
FROM Walmart 
GROUP BY Age  
ORDER BY Average_Purchase DESC

--Number of users that have stayed in their city for more than 5 years.
SELECT COUNT(User_ID) AS Users_With_5Plus_Years_Stay
FROM walmart
WHERE Stay_In_Current_City_Years = 5

--Top-selling product category for each occupation.
SELECT *FROM
(SELECT Occupation, Product_Category, SUM(Purchase) AS Total_Purchase,
RANK() OVER (PARTITION BY Occupation ORDER BY SUM(Purchase) DESC) AS Rank
FROM walmart
GROUP BY Occupation, Product_Category) AS OPTR
WHERE Rank = 1

--Comparison of purchase behavior between married and unmarried users.
SELECT Marital_Status, SUM(Purchase) AS Total_Purchase
FROM walmart
GROUP BY Marital_Status
ORDER BY SUM(Purchase) DESC



--Total number of purchases made by users who have changed cities (Stay_In_Current_City_Years = 0).
SELECT User_ID, Stay_In_Current_City_Years,SUM(Purchase) AS Total_Purchase
FROM walmart
WHERE Stay_In_Current_City_Years = 0
GROUP BY User_ID, Stay_In_Current_City_Years
ORDER BY Total_Purchase DESC



--The age group that contributes the most to purchases
SELECT *FROM
(SELECT Age AS Age_Group, SUM(Purchase) AS Total_Purchase,
RANK() OVER (ORDER BY SUM(Purchase ) DESC) AS Rank
FROM walmart
GROUP BY Age)  AS AGTP
WHERE Rank = 1


--The most common product category purchased by users in different stay durations.
SELECT *FROM
(SELECT User_ID, Product_Category, Stay_In_Current_City_Years AS Stay_Duration, COUNT(Product_Category) AS Product_Category_Count,
RANK() OVER (PARTITION BY Product_Category, Stay_In_Current_City_Years ORDER BY COUNT(Product_Category) DESC) AS Rank
FROM walmart
GROUP BY User_ID,Product_Category, Stay_In_Current_City_Years) AS UPSPR
WHERE Rank = 1
