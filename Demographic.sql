-- ANALYZING CUSTOMER DEMOGRAPHIC CHURN
-- Analyzing the customer base and churn rate aacross Gender Senior Citizen, Partner and Dependents.


-- Check Churn Rate by Gender

SELECT gender,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY gender;


-- Analyse Churn Rate by SeniorCitizen

SELECT SeniorCitizen,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY SeniorCitizen;


-- Analyse Churn Rate by Partner

SELECT Partner,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY Partner;


-- Analyse Churn Rate by Dependents

SELECT Dependents,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY Dependents;


-- Analysing Stayed Vs Churn By Gender

SELECT Gender,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Gender
ORDER BY Churn_Rate DESC;


-- Analysing Stayed Vs Churn By SeniorCitizen

SELECT SeniorCitizen,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY SeniorCitizen
ORDER BY Churn_Rate DESC;


-- Analysing Stayed Vs Churn By Partner

SELECT Partner,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Partner
ORDER BY Churn_Rate DESC;


-- Analysing Stayed Vs Churn By Dependents

SELECT Dependents,
Count(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Dependents
ORDER BY Churn_Rate DESC;
