-- Check for duplicate on CustomerID column

SELECT 
customerID,
COUNT(*) AS count_duplicate
FROM telco_churn
GROUP BY customerID
HAVING COUNT(*) > 1;   

-- No duplicate found

-- Check for total customer 

SELECT COUNT(*) AS total_customer
FROM telco_churn;

-- Check for unique values in the Customer ID column


SELECT COUNT(DISTINCT customerID)  unique_customer_id
FROM telco_churn;
