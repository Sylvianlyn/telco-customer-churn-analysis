-- After Cleaning our data we need to confirm our total customers uploaded
-- Verifying my clean telco table

SELECT *
  FROM clean_telco;


-- Checking for total customers available

SELECT COUNT(*) AS total_customers
FROM clean_telco;

-- Which Customers who left / churned and Stayed

SELECT Churn,
COUNT(*) AS Total_customers
FROM clean_telco
GROUP BY Churn
ORDER BY Total_customers; 

-- What is the overall Churn rate

SELECT 
COUNT(*) AS Total_customer,
SUM(IF(Churn = 'Yes', 1, 0)) AS Left_customers,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed_customers,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'No', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Stayed_Rate
FROM clean_telco;

-- Analyzing churn by total_customer

SELECT Churn,
COUNT(*) AS Customer,
SUM(IF(Churn = 'Yes', 1, 0)) AS Left_customers,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed_customers,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'No', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Stayed_Rate
FROM clean_telco
GROUP BY Churn;

-- Overall Rate of Stays Vs Leave

SELECT 'No' AS `CHURN`,
COUNT(Churn) AS `Count of Churn`,
CONCAT(ROUND(COUNT(Churn) * 100 /
( SELECT COUNT(CHURN) FROM clean_telco), 
1), '%') AS Churn_Rate 
FROM clean_telco
WHERE Churn = 'No'
UNION ALL
SELECT 'Yes' AS `CHURN`,
COUNT(Churn) AS `Count of Churn`,
CONCAT(ROUND(COUNT(Churn) * 100 /
( SELECT COUNT(CHURN) FROM clean_telco), 
1), '%') 
FROM clean_telco
WHERE Churn = 'Yes';
