# Telco-Customer-Churn-Analysis
A Telco Customer Churn Analysis project that explores customer churn and retention patterns in telecommunication company using MYSQL for data cleaning, transformation and exploratory data analysis, with Microsoft Excel used exclusively for dashboard creation and data visualization. 

<img width="1150" height="648" alt="image" src="https://github.com/user-attachments/assets/7943acf9-7eef-47b7-95db-ff319ecb7771" />

# Introduction

Customer retention is an important factor in the success of any telecommunications business and understanding why customers leaves, helps businesses and stakeholders to identify the potential risks, improve customer satisfaction, and develop effective retention strategies.
This dataset contains information about Customers who left within the last month and the column is called Churn.

• It also contains Services that each customer has signed up for like phone, multiple lines, internet, online security, online backup, device protection, tech support, and streaming TV and movies.

• And Customer Account information on how long they have been a customer, what is their contract, payment method, paperless billing, monthly charges, and total charges for each customers.

• Finally, Demographic information about customers, gender, age range, and if they have partners and dependents. 

This project explores customer churn and its analysis focuses on customer demographics, account information, subscribed services, contract types, payment methods, tenure, and monthly charges to identify patterns associated with customer churn.

# Objectives

The objectives of this project are to: Examine the overall customer churn and retention rates.

•	Identify customer groups with higher churn rates.

•	Investigate the relationship between contract types and customer churn.

•	Analyse churn patterns across payment methods and subscribed services.

•	Explore how customer tenure relates to churn.

•	Compare the average monthly charges of churned and retained customers.

•	Present key findings through Excel dashboard.

•	Provide data-driven recommendations that could help improve customer retention.

# Dataset Source

The dataset is a CSV file which contains a table entailing 7043 rows and 21 columns with a target variable, Churn, indicating whether a customer left the company (Yes) or remained with the company (No). The data was gotten from the Kaggle site https://www.kaggle.com/datasets/blastchar/telco-customer-churn

## TOOL: Microsoft Excel: 
https://github.com/Sylvianlyn/telco-customer-churn-analysis/blob/main/Sylvia_Telecom%20SQL%20Project.xlsx

## SQL: 
https://github.com/Sylvianlyn/telco-customer-churn-analysis/blob/main/Telcom_Cust_%20Sylvia_SQLProject.sql

# Data Cleaning And Preparation

My data preparation was performed in MYSQL with the following steps below.

# Checking for Missing Rows or Blanks 

During data cleaning using SQL queries to handle null values in Total Charges column. I identified 11 blank values in the Total Charges column during and realized these records belonged to customers with zero months of tenure.  Replaced them with 0.00 and altering the datatype to decimal so as to maintain numerical consistency in the column and prevent problem when performing numerical and descriptive calculations. This also help to ensure proper data type conversion, retain all customer records rather than deleting the 11 rows and support accurate data processing. 

<img width="626" height="447" alt="image" src="https://github.com/user-attachments/assets/37ba66d6-c9dc-4966-9802-dfb6f0640c65" />

# Checking for Duplicates Columns and Values

Added an sql query to check for the customerID column for any reoccurring values and get rid of them because customerID must be unique in this case.

# Cleaning Multiple Columns

Added an SQL query that trim out extra space from all column in the telco dataset. 

<img width="1120" height="445" alt="image" src="https://github.com/user-attachments/assets/a7f87b52-76a9-4b7d-bd4d-eedd987cb73d" />

# Converting Senior Citizen Column and other Columns to appropriate Data types

noticed that most of the data set were in text format except the Tenure, Monthly Charges and Total charges. Since SENIOR CITIZEN will need to be converted to yes/no. I changed the (0,1) to (No, Yes) and also the Tenure, Monthly and Total charges to numeric values.

<img width="496" height="467" alt="image" src="https://github.com/user-attachments/assets/5d30ead1-4ede-459e-a994-a07f8bb4badb" />

# Adding New Column Tenure Group From Tenure column

The tenure column contains the number of months each client has stayed with them with the highest was 72 months. Added an IF query conditional statement, that grouped the months from 1–12 months as “Short”, 12–24 months as “Intermediate” and 24 months and above as “Long” And named the new column as Tenure Group. Note: Using If Conditional statement on sql, we need to disable the SQL Safe mode temporary then reset back after running our code. 


<img width="962" height="504" alt="image" src="https://github.com/user-attachments/assets/c9640880-33d1-4d53-a16b-36192f4e0e1a" />

# Updating Contract Column

Change the Contract Column from  Month-month to 'Monthly', One year to 'Annually', Two year to 'Biannually' using the Replace query function in MYSQL. 


<img width="1022" height="392" alt="image" src="https://github.com/user-attachments/assets/c7fb8d06-0016-4269-8a36-04ef9669aaa0" />

# Exploratory Data Analysis (EDA)

EDA techniques are applied to gain insights into the dataset, identify patterns, and understand the distribution of variables.

# Descriptive Statistics Analysis

For a better understanding of the data distribution, i performed a descriptive summary statistics for numerical columns using MYSQL query. Since the Total Charges column is a numerical column, i replace it with 0 so has to help my calculation rather than deleting it and reducing my rows. The zero used is an assumed value based on the customers' zero tenure, and not as an independently verified billing amount. The full query code for the image below can be obtained from descriptive statistics.sql file.

<img width="541" height="317" alt="image" src="https://github.com/user-attachments/assets/4319e7a4-2116-47d3-9603-32c83651f4dc" />

# SQL Analysis

The analysis was conducted using MySQL queries, including:

•	SELECT and WHERE for data retrieval and filtering.

•	COUNT() and SUM() for customer counts.

•	AVG() for average monthly and total charges.

•	GROUP BY for segment-based analysis.

•	ORDER BY for sorting analytical results.

•	IF() for conditional calculations.

•	ROUND() for numerical presentation.

•	Subqueries and aggregate functions for percentage calculations.

# Data Analysis

In this data interpretation for overall chun, it is important to know that “NO” means customer “Stayed” while “YES” means “Churn/Leave” and deriving Insights on this dataset was performed using MYSQL queries and excel for the dashboard. 

<img width="510" height="503" alt="image" src="https://github.com/user-attachments/assets/55bf0d29-dc6b-4c65-b5c1-82f68709d39c" />

The query above shows total customers that left (1869/26.5%) and stayed (5174/73.5%) with their respective churn rate. while the image below shows the data visualization. 

<img width="1249" height="514" alt="image" src="https://github.com/user-attachments/assets/21324a25-55bb-40b8-8b94-6a28fe986382" />


# TenureGroup Distribution for Churned and Stayed Customers

<img width="507" height="508" alt="image" src="https://github.com/user-attachments/assets/240ac660-b8c1-411e-8eef-e8fe88110992" />

<img width="886" height="412" alt="image" src="https://github.com/user-attachments/assets/5e78be60-aa15-43d3-a535-e51be5c28a86" />

From the chat above we noticed that new customers have a higher tendency to leave, and churn decreases over time as the customers tenure with the company increases. This finding suggests that customer loyalty tends to strengthen over the course of their relationship within telecommunications company. I suggest that the company should focus on implementing targeted retention efforts for new customers to reduce churn and enhance customer satisfaction during the early stages of their service subscription. the screenshot query is just half of the query to get the whole query check tenure group dist.sql file

# Gender Tenure Group Distribution By Churned Vs Stayed Customers

Using sql query I identified female customers were 3,483, 2544 retained while 939 churned and among Male customers were 3,549, 2619 retained and 930 churned. This is indicating that the customer population and number of churned customers was relatively similar across genders, whereas its shows that long tenure customers represented the largest retained customer group for both genders, with female and male retained customers of 1632 and 1663 respectively across long tenure. I would recommend the importance of early customer engagement and retention strategies to reduce churn and build long term customer loyalty knowing that short tenure customer recorded the highest number of churn cases for both gender. the screenshot query is just half of the query to get the whole query check gender tenure dist.sql file

<img width="581" height="533" alt="image" src="https://github.com/user-attachments/assets/a91e19f8-8d4f-4a45-9e3e-e07d737b5ebb" />

<img width="891" height="430" alt="image" src="https://github.com/user-attachments/assets/df2fda90-faec-443a-a748-e6eaaf7b4094" />


# Demographic Analysis, Finding And Recommendation

Analyzing the customers across Gender, Senior Citizen, Partner and Dependents shows clear behavioral differences in customer retention and churned where out of 7,043 total customers, only 1869 churned and 5174 stayed. Both groups leave at nearly identical rates (26.9% Female vs 26.2% Male), creating for 50.2% and 49.8% of total churn respectively. Retention strategies do not need to be checked by gender. The Senior Citizens churn nearly double in rate. Although senior citizens represent a smaller portion of the customer base (1,142 vs. 5,901 non-seniors), they experience a 41.7% churn rate compared to 23.6% for non-senior citizens. I recommends that there should be a dedicated onboarding, simplified billing, and accessible tech support for older subscribers because they represent a high-impact retention opportunity. Also found at that Single customers are more likely to leave, that is customers without partners has (3,641) churn at 33.0% (1,200 lost), whereas customers with partners has (3,402) churn at only 19.7% (669 lost), single subscribers make up 64.2% of all churned customers.
Customers Without Dependents Drive Over 80% of Churn, this shows that subscribers without dependents (4,933) have a 31.3% churn rate (1,543 lost) and account for 82.6% of total company churn. Whereas, customers with dependents (2,110) show strong loyalty with only a 15.5% churn rate (326 lost), likely due to household reliance on shared internet and phone plans.
I would recommend there should be a Senior focused Support and Loyalty tier by introducing simplified plan tiers, priority phone support, and targeted loyalty discounts for customers aged 65+ to bring their 41.7% churn rate closer to the non-senior baseline (23.6%). Also target Single & Non-Dependent subscribers with flexible Perks, since solo households represent the largest share of churn (64.2% without partners; 82.6% without dependents),there should be an offer of personalized solo bundles, referral bonuses, or short-term contract incentives rather than relying solely on family plans.

<img width="1324" height="555" alt="image" src="https://github.com/user-attachments/assets/e8e757d6-52c9-46cc-bcf8-f83456403ce9" />


# Customer Account Analysis, Finding And Recommendation

An evaluation of customer account attributes across Tenure Group, Contract Type, Paperless Billing, and Payment Method highlights the strongest behavioral predictors of customer attrition (out of 7,043 total customers, with 1,869 churned and 5,174 retained)

Key Insights from the Visuals

• First-Year Customers Face the Highest Attrition Risk: Nearly half (47.4%) of Short-tenure customers (0–12 months) leave the company, accounting for 55.48% of all churn (1,037 lost). Once customers pass the two-year mark (Long tenure), their churn rate drops sharply to 14.0%, proving that retention strengthens significantly over time.

• Month-to-Month Contracts Drive Nearly 90% of Churn: Customers on Monthly contracts (3,875) churn at 42.7% (1,655 lost) and represent 88.55% of total company churn. In contrast, long-term commitments drastically stabilize retention, with Annually (11.3%) and Biennially (2.8%) contracts showing minimal attrition.

• Electronic Check Users Churn at Over Double the Rate of Auto-Pay Users: Subscribers paying via Electronic check (2,365) experience a 45.3% churn rate (1,071 lost), making up 57.30% of all churned customers. Customers enrolled in automatic payments—Bank transfer (16.7%) and Credit card (15.2%)—demonstrate much stronger retention.

• Paperless Billing Correlates with Higher Turnover: Customers using Paperless billing (4,171) churn at 33.6% (1,400 lost; 74.91% of all churn), more than double the 16.3% churn rate of customers receiving traditional paper bills (2,872). This likely overlaps with month-to-month and electronic check users who engage digitally and switch providers more easily.

I recommends a Strengthen First-Year Onboarding (0–12 Months): Implement proactive check-ins, welcome perks, and milestone rewards during a customer's first 90 to 180 days to reduce the 47.4% early-tenure drop-off.

• Secondly, Incentivize Upgrades from Monthly to Annual Contracts: Target high-risk Monthly subscribers (88.55% of churn) with discounted rate locks, free add-on months, or waived upgrade fees when switching to Annual or Biennial plans.
• Thirdly, Migrate Electronic Check Users to Automatic Payments: Audit the Electronic check payment experience for friction or billing surprises, and offer small monthly bill credits or loyalty points to encourage customers to switch to Automatic Bank Transfer or Credit Card payments.

<img width="1324" height="557" alt="image" src="https://github.com/user-attachments/assets/3e62c933-2ed8-4ac4-9634-bcb03ef26ddc" />


# Service Churn Analysis, Finding And Recommendation

This is an analysis of subscribed services across Phone Service, Internet Service, Tech Support, Online Security, Streaming Movies and Streaming Tv reveals critical retention drivers tied to service quality and protective ass ons.

Key Insights from the Visuals

The Fiber Optic Internet Is the first Service Driver of Churn. Customers who subscribed to Fiber optic internet (3,096) leaves at an alarming 41.9% (1,297 lost), accounting for 69.4% of all company churn. By contrast, DSL users (2,421) churn at less than half that rate (19.0%), and customers without internet service rarely leave (7.4%). This strongly points to pricing dissatisfaction, service reliability issues, or aggressive competitor offers in the fiber optic tier.

Also the lack of Tech Support & Online Security triples Churn risk: Among internet subscribers, those without Online Security (41.8% churn; 78.2% of all churn) or without Tech Support (41.6% churn; 77.4% of all churn) leave at nearly three times the rate of customers who have these add-ons (14.6% and 15.2% respectively). Protective and support services act as major retention anchors.

The Phone Service & Streaming have minimal differentiation: Phone Service status shows virtually no impact on churn (26.7% with phone vs. 24.9% without). Similarly, Streaming TV (30.1% with vs. 33.5% without) and Streaming Movies (29.9% with vs. 33.7% without) show only a slight (~3.5%) retention improvement when bundled, making them far weaker retention tools than security or tech support.

## Recommendation

I recommend an audit Fiber Optic Pricing and Network Reliability: Investigate service outages, speed throttling, and monthly pricing for Fiber optic customers (69.4% of total churn) to ensure pricing aligns with perceived value.

Secondly, bundle free or discounted Security & Tech Support should be encouraged. Offer Online Security and Tech Support free for the first 3–6 months—or bundle them directly into Fiber optic plans—to reduce churn from ~41.7% down toward the ~15% benchmark seen among protected subscribers.

<img width="1328" height="560" alt="image" src="https://github.com/user-attachments/assets/553543b2-0cd0-42c7-9794-708a18b119d1" />

# Executive Summary OR Project Conclusion

Across 7,043 customers, the overall churn rate stands at 26.54% (1,869 lost) while 73.46% (5,174) are retained. Combining insights across Demographics, Customer Account, and Services, the highest risk customer profile is a single, non-dependent subscriber on a month-to-month contract and in their first 12 months, and those paying via electronic check, and using Fiber optic internet without Tech Support or Online Security. Let focusing on retention budgets by converting Monthly and Electronic Check users to Annual AutoPay plans and bundling Tech Support and Online Security into Fiber optic packages will deliver the greatest reduction in customer Churned.

# THE DASHBOARD

A one page Excel dashboard was developed to provide a visual representation of the analysis conducted. This is a combination of the overall churn KPIs and charts covering the Service Account, Customer Service and Demographics of the dataset. 

<img width="1307" height="539" alt="image" src="https://github.com/user-attachments/assets/b7e07b19-662d-4621-bab3-593fd3626831" />

