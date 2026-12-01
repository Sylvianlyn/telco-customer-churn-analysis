-- Check for duplicate on CustomerID column

SELECT 
customerID,
COUNT(*) AS count_duplicate
FROM telco_churn
GROUP BY customerID
HAVING COUNT(*) > 1;   

-- No duplicate found
