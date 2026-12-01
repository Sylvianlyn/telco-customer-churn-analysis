-- Converting SeniorCitizen column from 0 to No and 1 to Yes
-- I Need to update the telco_churn table and set the SeniorCitizen column with the IF conditions.

UPDATE telco_churn
SET SeniorCitizen = IF(SeniorCitizen = '1', 'Yes', 'No')
WHERE SeniorCitizen IN (0, 1);

-- For the query above to work, I need to disable the SQL Safe mode temporarily to enable the query functionality

-- Disabling safe update temporarily

SET SQL_SAFE_UPDATES = 0;

-- Change SeniorCitizen datatype from integer to text

ALTER TABLE telco_churn
MODIFY SeniorCitizen VARCHAR(5);

-- To Verify that SeniorCitizen changes occured

SELECT SeniorCitizen,
COUNT(*) AS total_customers
FROM telco_churn
GROUP BY SeniorCitizen;

-- After Verifying the query, we rest 
-- Reseting My SQL Safe mode back to

SET SQL_SAFE_UPDATES = 0;
