-- Analyzing Stay/Churn Rate By TenureGroup Distribution of customer
-- Check how the tenuregroup distribute its churn rate acorss its retained and churn customers

SELECT 'Yes' AS `Churn\TenureGroup`,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/(SELECT COUNT(*) FROM clean_telco
WHERE tenure > 0),
 2), '%'
) AS Churn_Rate
FROM clean_telco
WHERE tenure > 0
UNION ALL
SELECT
CONCAT('   ', TenureGroup),
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0/ 
(SELECT COUNT(*) FROM clean_telco
WHERE tenure > 0) , 
2), '%'
) 
FROM clean_telco
WHERE tenure > 0
AND Churn = 'Yes'
GROUP BY TenureGroup
UNION ALL
SELECT 'No',
CONCAT(
ROUND(SUM(IF(Churn = 'No', 1, 0)) * 100.0 /
(SELECT COUNT(*) FROM clean_telco
WHERE tenure > 0),
 2), '%'
) 
FROM clean_telco
WHERE tenure > 0
UNION ALL
SELECT
CONCAT('   ', TenureGroup),
CONCAT(
ROUND(SUM(IF(Churn = 'No', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco
WHERE tenure > 0),
 2), '%'
) 
FROM clean_telco
WHERE tenure > 0
AND Churn = 'No'
GROUP BY TenureGroup;
