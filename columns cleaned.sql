-- Cleaning each column to remove wild spaces
-- Triming extra wild space in columns from columnn name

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
