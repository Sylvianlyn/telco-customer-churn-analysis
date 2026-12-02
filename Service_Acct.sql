-- Services Churn Analysis
-- An analysis of subscribed services across Phone Service, Internet Service, Tech Support, Online Security, Streaming Movies and Streaming Tv


-- Analyzing churn by InternetService

SELECT InternetService,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY InternetService
ORDER BY Churn_Rate DESC;


-- Analyzing churn by PhoneService

SELECT PhoneService,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate, 
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY PhoneService
ORDER BY Churn_Rate DESC;


-- Analyzing churn by OnlineService

SELECT OnlineSecurity,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate, 
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY OnlineSecurity
ORDER BY Churn_Rate DESC;


-- Analyzing TechSupport

SELECT TechSupport,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY TechSupport
ORDER BY Churn_Rate DESC;


-- Analyzing churn by StreamingTv

SELECT StreamingTv,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate, 
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY StreamingTv
ORDER BY Churn_Rate DESC;


-- Analyzing churn by StreamingMovies

SELECT StreamingMovies,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate, 
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY StreamingMovies
ORDER BY Churn_Rate DESC;
