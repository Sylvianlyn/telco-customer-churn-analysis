-- Creaating KPIs Query 

SELECT 
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges,
ROUND(AVG(IF
(Churn = 'Yes', MonthlyCharges, NULL)), 
2) AS avg_monthcharges_left,
ROUND(AVG(IF
(Churn = 'No', MonthlyCharges, NULL)), 
2) AS avg_monthcharges_stayed
FROM clean_telco
WHERE TotalCharges >= 0.00;
