-- Check for gender, tenureGroup distrubtion among churned and stayed customers
-- Analysis tenureGroup/Gender By stayed and churned with all total values


SELECT 'Female' AS `Gender, Churn and Tenure`,
COUNT(*) AS `Count of Churn`
FROM clean_telco
WHERE gender = 'Female'
AND tenure > 0
UNION ALL
SELECT
'   No',
COUNT(*)
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'No'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
COUNT(*)
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'No'
AND tenure > 0
GROUP BY TenureGroup
UNION ALL 
SELECT
'   Yes',
COUNT(*) 
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'Yes'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
COUNT(*)
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'Yes'
AND tenure > 0
Group BY TenureGroup
UNION ALL
SELECT 'Male',
COUNT(*)
FROM clean_telco
WHERE gender = 'Male'
AND tenure > 0
UNION ALL
SELECT
'   No',
COUNT(*) 
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'No'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
COUNT(*) 
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'No'
AND tenure > 0
GROUP BY TenureGroup
UNION ALL 
SELECT
'   Yes',
COUNT(*)
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'Yes'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
COUNT(*)
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'Yes'
AND tenure > 0
Group BY TenureGroup;
