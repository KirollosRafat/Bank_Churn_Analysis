SELECT *
FROM bank_churn;

SELECT COUNT(*) AS Customers_Total_Number
FROM bank_churn;

# Let us first check how many customers churned
WITH Churn AS
(
SELECT COUNT(Exited) AS Churned_Customers_Number,
(SELECT COUNT(*) FROM bank_churn) AS Customers_Total_Number
FROM bank_churn
WHERE Exited = 1
)
SELECT *,
ROUND((Churned_Customers_Number/Customers_Total_Number) * 100 ,2) AS Churn_Percentage
FROM Churn;

# There is 20.37% of customers exited the bank

# Quick View of The Data
SELECT Geography,Age,Tenure,Balance,NumOfProducts,HasCrCard,IsActiveMember,EstimatedSalary
FROM bank_churn
WHERE Exited = 1;

# Let us dig into the data to see possible reason for customers to exit the bank:
-- Check the most churn-prone Geography

SELECT Geography,SUM(Exited) AS total_churned_per_country
FROM bank_churn
WHERE Exited = 1
GROUP BY Geography
ORDER BY total_churned_per_country DESC;

# Germany Has the highest churners then France and spain the least one

-- Check the most churn-prone Age
-- This will help identify which group age we should address 
WITH churn_age AS
(
SELECT 
CASE
	WHEN Age < 20 THEN 'Young_Age'
	WHEN Age BETWEEN 20 AND 40 THEN 'Middle_Age'
    WHEN Age BETWEEN 41 AND 60 THEN 'Old_Age'
    WHEN Age > 60 THEN 'Elderly_Age'
END AS Group_Age,Exited
FROM bank_churn
WHERE Exited = 1
)
SELECT Group_Age,COUNT(Exited) AS churned
FROM churn_age 
GROUP BY Group_Age;
# Most of the churned people are Old and Middle Age

-- Tenure and Churners

SELECT Tenure,SUM(Exited) AS total_churned_per_Tenure
FROM bank_churn
WHERE Exited = 1
GROUP BY Tenure
ORDER BY total_churned_per_Tenure DESC
LIMIT 5; -- Inspect the highest Five Tenures 

# Most People leave after in a window of (1,3,4,5,9) years

-- Check how many active memeber churned and their balances 

SELECT Geography,SUM(Exited) AS total_churned_per_Tenure
FROM bank_churn
WHERE Exited = 1 AND IsActiveMember = 0
GROUP BY Geography;

## Seems as a key feature to keep in mind is wether there are credit card activity is up or they are not active no more
# In other words, people with inactive credit cards have a higher tendacy to **Churn** the bank

SELECT Geography,ROUND(AVG(EstimatedSalary),2) AS avg_salary
FROM bank_churn
WHERE Exited = 1
GROUP BY Geography
ORDER BY avg_salary DESC;

## Another very important note to be taken as people's salary increases their vulnerablity to be churned decreases
# Spain with the highest average salary tend to have the lowest number of churners
-- We can set the average salary for people that would have credit cards to be at certain threshold to reduce churn probability

# Number of products for each churner taking into mind it has a credit card or not 
 
SELECT Geography,SUM(NumOfProducts) AS total_num_products,SUM(Exited) AS total_churned_per_Tenure
FROM bank_churn
WHERE Exited = 1 AND IsActiveMember = 0
GROUP BY Geography
ORDER BY total_num_products DESC;

# When Number of products increases, this leaves a high probability for churn
# It does not make sense to me , but maybe that becasue when number of products increases this leaves a space for mistakes 

## Let us see Who tend to leave more (Male,Female)
SELECT Gender,SUM(Exited) AS total_churned
FROM bank_churn 
WHERE Exited = 1
GROUP BY Gender
ORDER BY 2;

# Female Customers tend to leave more than Male Customers Which can be handled easily through equal care and marketing.

## Check the realtion between Balance and the Exit 

SELECT Geography,COUNT(Balance) AS zero_balance,SUM(Exited) AS total_churned_per_Tenure
FROM bank_churn
WHERE Exited = 1 AND Balance = 0
GROUP BY Geography
ORDER BY zero_balance DESC;

# Vola, All the people churned also have zero balances in both France and Spain 
# In Geramny, no one has zero balances with the presence with Churn and that's maybe for different reasons