USE `telco_churn_db2`;

SELECT *
FROM telco_churn;

-- Count total rows to ensured all were imported

SELECT COUNT(*) AS total_rows
FROM telco_churn;

-- Cleaning the dataset
-- Count for missing values in totalcharges

SELECT COUNT(TotalCharges) AS blank_totalcharges
FROM telco_churn
WHERE TotalCharges IS NULL
OR TRIM(TotalCharges) = '';


-- Confirms for blank values 

SELECT
customerID, tenure,
MonthlyCharges, TotalCharges
FROM telco_churn
WHERE TotalCharges IS NULL
OR TRIM(TotalCharges) = '';

-- Checking for duplicate

SELECT 
customerID,
COUNT(*) AS count_duplicate
FROM telco_churn
GROUP BY customerID
HAVING COUNT(*) > 1;   -- no duplicate here

-- Triming extra wild space

SELECT
TRIM(customerID) AS customerID, TRIM(gender) AS gender,
TRIM(Partner) AS Partner, TRIM(SeniorCitizen) AS SeniorCitizen, 
TRIM(Dependents) AS Dependents, TRIM(tenure) AS tenure, 
TRIM(PhoneService) AS PhoneService, TRIM(MultipleLines) AS MultipleLines, 
TRIM(InternetService) AS InternetService, TRIM(OnlineSecurity) AS OnlineService, 
TRIM(OnlineBackup) AS OnlineBackup, TRIM(DeviceProtection) AS DeviceProtection, 
TRIM(TechSupport) AS TechSupport, TRIM(StreamingTV) AS StreamingTV, 
TRIM(StreamingMovies) AS StreamingMovies, TRIM(Contract) AS Contract, 
TRIM(PaperlessBilling) AS PaperlessBilling, TRIM(PaymentMethod) AS PaymentMethod, 
TRIM(MonthlyCharges) AS MonthlyCharges, TRIM(TotalCharges) AS TotalCharges, 
TRIM(Churn) AS Churn

FROM telco_churn;

-- Convert SeniorCitizen from 0 to No and 1 to Yes

SELECT REPLACE(REPLACE(SeniorCitizen, 1, 'Yes'), 0, 'No')
FROM telco_churn;

-- Change SeniorCitizen datatype from int to Varchar
ALTER TABLE telco_churn
MODIFY SeniorCitizen VARCHAR(5);

-- Update our SeniorCitizen column
UPDATE telco_churn
SET SeniorCitizen = REPLACE(REPLACE(SeniorCitizen, '1', 'Yes'), '0', 'No');

-- Disable safe update mode temporarily
SET SQL_SAFE_UPDATES = 0;

-- Check my changes 
SELECT SeniorCitizen,
COUNT(*) AS total_customers
FROM telco_churn
GROUP BY SeniorCitizen;

-- Too change the Null values in TotalCharges to 0.00

UPDATE telco_churn
SET TotalCharges = '0.00'
WHERE TotalCharges IS NULL
OR TRIM(TotalCharges) = '';

-- To verify if the Null values changes occurs

SELECT COUNT(TotalCharges) AS total_charges
FROM telco_churn
WHERE TRIM(TotalCharges) = '0.00';

-- Lets change the TotalCharges datatypes into decimal
ALTER TABLE telco_churn
MODIFY TotalCharges DECIMAL(10, 2);

-- Lets replace the Month-month to monthly, One year to Annually, Two year to Biannually in the Contract column.

UPDATE telco_churn
SET Contract = REPLACE(REPLACE(REPLACE(Contract, 'Month-to-month', 'Monthly'), 'One year', 'Annually'), 'Two year', 'Biannually');

-- Check for Contract
SELECT Contract, 
       COUNT(*) AS count_group
FROM telco_churn
GROUP BY Contract
ORDER BY Contract DESC; 

-- Lets convert tenure from 0-12 to short, 13-24 to intermediate, less than or equal to 72 to long and name it tenuregroup
-- Add a new column: TenureGroup

ALTER TABLE telco_churn
ADD COLUMN TenureGroup VARCHAR(20);

-- Using the IF conditions to include values in my TenureGroup, but we need to set our sql safe mode to zero

-- Resetting safe update mode temporarily
SET SQL_SAFE_UPDATES = 0;

-- Then convert tenure from less than and equal to 12 to 'Short', less than and equal to 24 to 'Intermediate', and greater than 24 to 'Long'.

UPDATE telco_churn
SET TenureGroup = IF(tenure <= 12, 'Short',
IF(tenure <= 24, 'Intermediate', 'Long'
));

-- Check for TenureGroup
SELECT TenureGROUP, 
       COUNT(*) AS count_group
FROM telco_churn
GROUP BY TenureGroup; 

-- Reenforcing safe update mode temporarily
SET SQL_SAFE_UPDATES = 1;


-- Create a Cleaned telco_Churn table and rename thhe table As clean_telco

DROP TABLE IF EXISTS clean_telco;
CREATE TABLE clean_telco AS
SELECT 
  customerID, gender, 
  SeniorCitizen, Partner, 
  Dependents, tenure, 
  PhoneService, MultipleLines, 
  InternetService, OnlineSecurity, 
  OnlineBackup, DeviceProtection,
  TechSupport, StreamingTV, 
  StreamingMovies,  Contract, 
  PaperlessBilling, PaymentMethod, 
  MonthlyCharges, TotalCharges, 
  Churn, TenureGroup
  
FROM telco_churn;


-- Verifying my clean telco table
-- Confirm That all rows and column has been imported 

SELECT * 
FROM clean_telco;

-- Checking for total rows

SELECT COUNT(*) AS total_customers   
FROM clean_telco;


-- DEMOGRAPHIC ANALYZES

-- Check SeniorCitizen

SELECT SeniorCitizen,
COUNT(*) AS count_SeniorCitizen
FROM clean_telco
GROUP BY SeniorCitizen;

-- Count of Gender

SELECT gender,
COUNT(*) AS Gender_count
FROM clean_telco
GROUP BY gender;

-- Count of Partner

SELECT Partner,
COUNT(*) AS Partner_count
FROM clean_telco
GROUP BY Partner;

-- Count of Dependents

SELECT Dependents,
COUNT(*) AS Dependents_count
FROM clean_telco
GROUP BY Dependents;

-- Check Contract

SELECT Contract,
COUNT(*) AS total_count
FROM clean_telco
GROUP BY Contract;

--  Check TotalCharges

SELECT 
Contract,
SUM(TotalCharges) AS total_charges,
AVG(TotalCharges) AS AVG_total_charges
FROM clean_telco
GROUP BY Contract;

-- 1. Customers who left / churned and Stayed

SELECT Churn,
COUNT(*) AS Customers
FROM clean_telco
GROUP BY Churn
ORDER BY Customers; 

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
1), '%') AS Churn_rate 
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

-- ANALYZING CUSTOMER DEMOGRAPHIC CHURN

-- Analyse Churn Rate by Gender

SELECT gender,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY gender;

-- Analyse Churn Rate by SeniorCitizen

SELECT SeniorCitizen,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY SeniorCitizen;

-- Analyse Churn Rate by Partner

SELECT Partner,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY Partner;

-- Analyse Churn Rate by Dependents

SELECT Dependents,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY Dependents;

-- Analysing Stayed Vs Churn By Gender

SELECT Gender,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Gender
ORDER BY Churn_Rate DESC;

-- Analysing Stayed Vs Churn By SeniorCitizen

SELECT SeniorCitizen,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY SeniorCitizen
ORDER BY Churn_Rate DESC;

-- Analysing Stayed Vs Churn By Partner

SELECT Partner,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Partner
ORDER BY Churn_Rate DESC;

-- Analysing Stayed Vs Churn By Dependents

SELECT Dependents,
Count(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Dependents
ORDER BY Churn_Rate DESC;


-- Analyzing Stay/Churn Rate By TenureGroup Distribution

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

-- Analyzing Gender, tenuregroup Distribution by churned/Stayed

SELECT 'Female' AS `Gender, Churn and Tenure`,
CAST('' AS CHAR(20)) AS `Count of Churn`, 
1 AS SortOrder
UNION ALL
SELECT
'   No',
CAST(COUNT(*) AS CHAR(20)), 2
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'No'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
CAST(COUNT(*) AS CHAR(20)), 3
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'No'
AND tenure > 0
GROUP BY TenureGroup
UNION ALL 
SELECT
'   Yes',
CAST(COUNT(*) AS CHAR(20)), 4
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'Yes'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
CAST(COUNT(*) AS CHAR(20)), 5
FROM clean_telco
WHERE gender = 'Female'
AND Churn = 'Yes'
AND tenure > 0
Group BY TenureGroup
UNION ALL
SELECT 'Male',
'', 6
UNION ALL
SELECT
'   No',
CAST(COUNT(*) AS CHAR(20)), 7
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'No'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
CAST(COUNT(*) AS CHAR(20)), 8
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'No'
AND tenure > 0
GROUP BY TenureGroup
UNION ALL 
SELECT
'   Yes',
CAST(COUNT(*) AS CHAR(20)), 9
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'Yes'
AND tenure > 0
UNION ALL 
SELECT
CONCAT('    ', TenureGroup), 
CAST(COUNT(*) AS CHAR(20)), 10
FROM clean_telco
WHERE gender = 'Male'
AND Churn = 'Yes'
AND tenure > 0
Group BY TenureGroup
ORDER BY SortOrder, `Gender, Churn and Tenure`;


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

-- Descriptive Analysis Calculation

# Calculating Numerical Descriptive Analysis
-- This query calculates all eight statistical measures for tenure, MonthlyCharges and TotalCharges

WITH NumericData AS (
    SELECT
        'Monthly Charges' AS Variable,
        MonthlyCharges AS Value
    FROM clean_telco
   
   UNION ALL
    SELECT
        'Total Charges',
        TotalCharges
    FROM clean_telco
   
   UNION ALL
    SELECT
        'Tenure (Months)',
        tenure
    FROM clean_telco
),
RankedData AS (
    SELECT
        Variable, Value,
        ROW_NUMBER() OVER (
            PARTITION BY Variable ORDER BY Value) AS RowNumber,
        COUNT(*) OVER (
            PARTITION BY Variable) AS TotalRows
    FROM NumericData
)
SELECT
    Variable,
    COUNT(*) AS `Count`,
    ROUND(MIN(Value), 2) AS `Minimum`,
    ROUND(MAX(Value), 2) AS `Maximum`,
    ROUND(AVG(Value), 2) AS `Mean`,
    ROUND(AVG(IF(
                RowNumber IN (FLOOR((TotalRows + 1) / 2),
                    FLOOR((TotalRows + 2) / 2)
                ),
                Value, NULL)
        ), 2) AS `Median`,
    ROUND(STDDEV_POP(Value), 2) AS `Standard Deviation`,
    ROUND(MAX(Value) - MIN(Value), 2) AS `Range`,
    ROUND(SUM(Value), 2) AS `Total`
    
FROM RankedData
GROUP BY Variable
ORDER BY FIELD(
    Variable,
    'Monthly Charges',
    'Total Charges',
    'Tenure (Months)'
);

WITH NumericData AS (
    SELECT 'Monthly Charges' AS Variable, MonthlyCharges AS Value
    FROM clean_telco

    UNION ALL
    SELECT 'Total Charges', TotalCharges
    FROM clean_telco

    UNION ALL
    SELECT 'Tenure (Months)', tenure
    FROM clean_telco
),

RankedData AS (
    SELECT
        Variable,
        Value,
        ROW_NUMBER() OVER (
            PARTITION BY Variable ORDER BY Value
        ) AS RowNumber,
        COUNT(*) OVER (
            PARTITION BY Variable
        ) AS TotalRows
    FROM NumericData
),

Stats AS (
    SELECT
        Variable,
        COUNT(*) AS N,
        SUM(Value) AS Total,
        MIN(Value) AS Minimum,
        MAX(Value) AS Maximum,
        AVG(Value) AS MeanValue,
        VAR_SAMP(Value) AS SampleVariance,
        STDDEV_SAMP(Value) AS SampleStdDev,

        AVG(IF(RowNumber IN (
                    FLOOR((TotalRows + 1) / 2),
                    FLOOR((TotalRows + 2) / 2)),
                Value,
                NULL)
        ) AS MedianValue

    FROM RankedData
    GROUP BY Variable
),

ModeCounts AS (
    SELECT
        Variable,
        Value,
        COUNT(*) AS Frequency
    FROM NumericData
    GROUP BY Variable, Value
),

ModeRanked AS (
    SELECT
        Variable,
        Value,
        ROW_NUMBER() OVER (
            PARTITION BY Variable
            ORDER BY Frequency DESC, Value ASC
        ) AS ModeRank
    FROM ModeCounts
),

ModeData AS (
    SELECT
        Variable,
        MAX(IF(ModeRank = 1, Value, NULL)) AS ModeValue
    FROM ModeRanked
    GROUP BY Variable
),

ShapeData AS (
    SELECT
        d.Variable,
        s.N * SUM(
            POW((d.Value - s.MeanValue) / s.SampleStdDev, 3)
        ) / ((s.N - 1) * (s.N - 2)) AS Skewness,
        
        (s.N * (s.N + 1) *
            SUM(POW(d.Value - s.MeanValue, 4))
            /
            ((s.N - 1) * (s.N - 2) * (s.N - 3) *
                POW(s.SampleVariance, 2))
        )
        -
        (3 * POW(s.N - 1, 2) /
            ((s.N - 2) * (s.N - 3))
        ) AS Kurtosis

    FROM NumericData d
    JOIN Stats s
        ON d.Variable = s.Variable
    GROUP BY
        d.Variable,
        s.N,
        s.MeanValue,
        s.SampleStdDev,
        s.SampleVariance
),

Summary AS (
    SELECT
        s.*,
        m.ModeValue,
        sh.Skewness,
        sh.Kurtosis
    FROM Stats s
    LEFT JOIN ModeData m
        ON s.Variable = m.Variable
    LEFT JOIN ShapeData sh
        ON s.Variable = sh.Variable
)
SELECT
    'Count' AS Statistic,
    MAX(IF(Variable = 'Monthly Charges', N, NULL)) AS Monthly_Charges,
    MAX(IF(Variable = 'Total Charges', N, NULL)) AS Total_Charges,
    MAX(IF(Variable = 'Tenure (Months)', N, NULL)) AS Tenure

FROM Summary
UNION ALL

SELECT
    'Mean',
    MAX(IF(Variable = 'Monthly Charges', ROUND(MeanValue, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(MeanValue, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(MeanValue, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Standard Error',
    MAX(IF(Variable = 'Monthly Charges', ROUND(SampleStdDev / SQRT(N), 4), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(SampleStdDev / SQRT(N), 4), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(SampleStdDev / SQRT(N), 4), NULL))
FROM Summary
UNION ALL
SELECT
    'Median',
    MAX(IF(Variable = 'Monthly Charges', ROUND(MedianValue, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(MedianValue, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(MedianValue, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Mode',
    MAX(IF(Variable = 'Monthly Charges', ROUND(ModeValue, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(ModeValue, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(ModeValue, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Standard Deviation',
    MAX(IF(Variable = 'Monthly Charges', ROUND(SampleStdDev, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(SampleStdDev, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(SampleStdDev, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Sample Variance',
    MAX(IF(Variable = 'Monthly Charges', ROUND(SampleVariance, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(SampleVariance, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(SampleVariance, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Kurtosis',
    MAX(IF(Variable = 'Monthly Charges', ROUND(Kurtosis, 4), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(Kurtosis, 4), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(Kurtosis, 4), NULL))
FROM Summary
UNION ALL
SELECT
    'Skewness',
    MAX(IF(Variable = 'Monthly Charges', ROUND(Skewness, 4), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(Skewness, 4), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(Skewness, 4), NULL))
FROM Summary
UNION ALL
SELECT
    'Range',
    MAX(IF(Variable = 'Monthly Charges', ROUND(Maximum - Minimum, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(Maximum - Minimum, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(Maximum - Minimum, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Minimum',
    MAX(IF(Variable = 'Monthly Charges', ROUND(Minimum, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(Minimum, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(Minimum, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Maximum',
    MAX(IF(Variable = 'Monthly Charges', ROUND(Maximum, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(Maximum, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(Maximum, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Sum',
    MAX(IF(Variable = 'Monthly Charges', ROUND(Total, 2), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(Total, 2), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(Total, 2), NULL))
FROM Summary
UNION ALL
SELECT
    'Confidence Level (95%)',
    MAX(IF(Variable = 'Monthly Charges', ROUND(1.96 * SampleStdDev / SQRT(N), 4), NULL)),
    MAX(IF(Variable = 'Total Charges', ROUND(1.96 * SampleStdDev / SQRT(N), 4), NULL)),
    MAX(IF(Variable = 'Tenure (Months)', ROUND(1.96 * SampleStdDev / SQRT(N), 4), NULL))
FROM Summary;


-- Analyzing churn by SeniorCitizen

SELECT SeniorCitizen,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY SeniorCitizen;

-- Analyzing churn by Partner

SELECT Partner,
COUNT(*) AS Total_customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY Partner;

-- Analyzing churn by Dependents

SELECT Dependents,
COUNT(*) AS total_customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS YES,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate
FROM clean_telco
GROUP BY Dependents;


-- ANALYSING CUSTOMER ACCOUNT CHURN
-- Analyzing churn Rate by TenureGroup

SELECT TenureGroup,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY TenureGroup
ORDER BY Churn_Rate DESC;

-- Analyzing Churn by Tenure (Month)

SELECT tenure As `Tenure (Months)`,
COUNT(*) AS Total_Customers,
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
WHERE tenure > 0
GROUP BY tenure
ORDER BY tenure;

-- Analyzing churn by Contract

SELECT Contract,
COUNT(*) AS Total_Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY Contract
ORDER BY Churn_Rate;


-- Analyze churn by PaperlessBilling

SELECT PaperlessBilling,
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY PaperlessBilling
ORDER BY Churn_Rate;


-- Analyzing churn by PaymentMethod

SELECT PaymentMethod,
COUNT(*) AS Total_Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'No', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0 / 
(SELECT COUNT(*) FROM clean_telco WHERE Churn = 'Yes'), 2), '%'
) AS pct_of_all_churners
FROM clean_telco
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;


-- SERVICE ANALYSIS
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


-- Analyzing churn by PhoneService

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


-- Analyzing Revenue and Charges
-- Calculating the average MonthlyCharges and TotalCharges by Churn


SELECT Churn,
COUNT(*) AS total_customer,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges
FROM clean_telco
GROUP BY Churn;


-- Average MonthlyCharges For churned and retained Customers

SELECT 
IF(Churn = 'Yes', 'Churned', 'Stayed') AS Customer_status,
COUNT(*) AS Customers, 
CONCAT('$',  ROUND
(AVG(MonthlyCharges), 2) 
) AS Avg_MonthlyCharges
FROM clean_telco
GROUP By Churn
ORDER BY Churn DESC;

-- Calculating the average MonthlyCharges and TotalCharges and Sum MonthlyCharges and TotalCharges by Churn

SELECT Churn,
COUNT(*) AS total_customer,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(SUM(MonthlyCharges), 2) AS Sum_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges,
ROUND(SUM(TotalCharges), 2) AS Sum_totalcharges
FROM clean_telco
GROUP BY Churn;

-- Compare Monthly and Totalcharges by Contract

SELECT Contract,
COUNT(*) AS Customer,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges
FROM clean_telco
GROUP BY Contract
ORDER BY avg_totalcharges DESC;

-- Compare average charges of those customers that stayed and left

SELECT
ROUND(AVG(IF
(Churn = 'Yes', MonthlyCharges, NULL)), 
2) AS avg_charges_left,
ROUND(AVG(IF
(Churn = 'No', MonthlyCharges, NULL)), 
2) AS avg_charges_stayed
FROM clean_telco;


-- Creaating KPIs Query 

SELECT 
COUNT(*) AS Customers,
SUM(IF(Churn = 'Yes', 1, 0)) AS Churned,
SUM(IF(Churn = 'NO', 1, 0)) AS Stayed,
CONCAT(
ROUND(SUM(IF(Churn = 'Yes', 1, 0)) * 100.0
/ COUNT(*) , 2), '%'
) AS Churn_Rate,
ROUND(AVG(MonthlyCharges), 2) AS avg_monthlycharges,
ROUND(AVG(TotalCharges), 2) AS avg_totalcharges,
ROUND(AVG(IF
(Churn = 'Yes', MonthlyCharges, NULL)), 
2) AS avg_monthcharges_left,
ROUND(AVG(IF
(Churn = 'No', MonthlyCharges, NULL)), 
2) AS avg_monthcharges_stayed
FROM clean_telco
WHERE TotalCharges >= 0.00;

