-- Replace the Month-month to monthly, One year to Annually, Two year to Biannually in the Contract column.
-- update our table and set our replace conditions

UPDATE telco_churn
SET Contract = REPLACE(REPLACE(REPLACE(Contract, 'Month-to-month', 'Monthly'), 'One year', 'Annually'), 'Two year', 'Biannually');

-- Check for Contract changes
SELECT Contract, 
       COUNT(*) AS count_group
FROM telco_churn
GROUP BY Contract
ORDER BY Contract DESC; 
