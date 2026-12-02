-- ANALYSING CUSTOMER ACCOUNT CHURN
-- Analyse customer account attributes across Tenure Group, Papperless Billing, Contract Type and Payment Method

-- Analyzing churn Rate by TenureGroup

SELECT TenureGroup,
COUNT(*) AS Customers,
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
GROUP BY TenureGroup
ORDER BY Churn_Rate DESC;


-- Analyzing churn by Contract

SELECT Contract,
COUNT(*) AS Total_Customers,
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
GROUP BY Contract
ORDER BY Churn_Rate;


-- Analyze churn by PaperlessBilling

SELECT PaperlessBilling,
COUNT(*) AS Customers,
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
GROUP BY PaperlessBilling
ORDER BY Churn_Rate;


-- Analyzing churn by PaymentMethod

SELECT PaymentMethod,
COUNT(*) AS Total_Customers,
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
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;
