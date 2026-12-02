-- Analyzing Revenue and Charges of the average MonthlyCharges and TotalCharges
-- Calcuating the revenue of customer churned and stayed


-- Calculating the average MonthlyCharges and TotalCharges by Churn

SELECT Churn,
COUNT(*) AS total_customer,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges
FROM clean_telco
GROUP BY Churn;


-- Average MonthlyCharges For churned and retained Customers

SELECT 
IF(Churn = 'Yes', 'Churned', 'Stayed') AS Customer_status,
COUNT(*) AS Customers, 
CONCAT('$',  ROUND
(AVG(MonthlyCharges), 2) 
) AS Avg_MonthlyCharges
FROM clean_telco
GROUP By Churn
ORDER BY Churn DESC;


-- Calculating the average MonthlyCharges and TotalCharges and Sum MonthlyCharges and TotalCharges by Churn

SELECT Churn,
COUNT(*) AS total_customer,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(SUM(MonthlyCharges), 2) AS Sum_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges,
ROUND(SUM(TotalCharges), 2) AS Sum_totalcharges
FROM clean_telco
GROUP BY Churn;


-- Compare Monthly and Totalcharges by Contract

SELECT Contract,
COUNT(*) AS Customer,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges
FROM clean_telco
GROUP BY Contract
ORDER BY avg_totalcharges DESC;
