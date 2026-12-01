-- Count for missing values in totalcharges

SELECT COUNT(TotalCharges) AS blank_totalcharges
FROM telco_churn
WHERE TotalCharges IS NULL
OR TRIM(TotalCharges) = '';

-- We had 11 blank in TotalCharges column
-- Replacing the blank with 0.00, i disabled my safe update mode temporarily

-- Disable safe update mode temporarily
SET SQL_SAFE_UPDATES = 0;

-- Update table name and Set TotalCharges to 0.00
-- Too change the Null values in TotalCharges to 0.00

UPDATE telco_churn
SET TotalCharges = '0.00'
WHERE TotalCharges IS NULL
OR TRIM(TotalCharges) = '';

-- To verify if the Null values changes occurs

SELECT COUNT(TotalCharges) AS total_charges
FROM telco_churn
WHERE TRIM(TotalCharges) = '0.00';

-- Alter TotalCharges datatypes into decimal

ALTER TABLE telco_churn
MODIFY TotalCharges DECIMAL(10, 2);

-- Reset the safe update mode back
SET SQL_SAFE_UPDATES = 1;

-- However, i reset my safe update after completing all my data cleaning, replacing and transforming.
 
-- I replaced Null values with 0.00 and altering the datatype to decimal helps maintain numerical consistency in the column and prevent problem when performing numerical and descriptive calculations. 
-- This also help to ensure proper data type conversion, retain all customer records rather than deleting the 11 rows and support accurate data processing.
