# Calculating Numerical Descriptive Analysis for better understanding of data distribution. 
-- This query calculates all only eight statistical measures for tenure, MonthlyCharges and TotalCharges as the rows.
-- There is also full comprehensive descriptive statistics query below, after this first query 

  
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


-- PERFORMING COMPREHENSIVE DESCRIPTIVE STATISTICS REPORT
-- Also creating the full Descriptive analysis with tenure(month), MonthlyCharges and TotalCharges as the columns
-- Descriptive Analysis Calculation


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
