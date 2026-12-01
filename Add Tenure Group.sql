-- The tenure column represented the number of months each client has stayed with them which the highest was 72 months
-- Lets convert tenure from 0-12 to short, 13-24 to intermediate, less than or equal to 72 to long and name it tenuregroup

-- Add a new column: TenureGroup

ALTER TABLE telco_churn
ADD COLUMN TenureGroup VARCHAR(20);

-- Using the IF conditions to include values in my TenureGroup

UPDATE telco_churn
SET TenureGroup = IF(tenure <= 12, 'Short',
IF(tenure <= 24, 'Intermediate', 'Long'
));

-- Since i am using IF Conditions, i had to disable the SQL safe mode temporary
-- Then rerun the query above

SET SQL_SAFE_UPDATES = 0;

-- Check for The new TenureGroup column

SELECT TenureGROUP, 
       COUNT(*) AS count_group
FROM telco_churn
GROUP BY TenureGroup; 

-- Reenforcing safe update mode 
SET SQL_SAFE_UPDATES = 1;
