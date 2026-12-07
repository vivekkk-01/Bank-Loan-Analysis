
-- PROJECT 4 BANK LOAN ANALYSIS--

CREATE DATABASE bank_loan_analysis;

USE  bank_loan_analysis;

-- IMPORT DATA -- 

CREATE TABLE bank_loan (
    person_age INT,
    person_gender VARCHAR(20),
    person_education VARCHAR(50),
    person_income DECIMAL(12,2),
    person_emp_exp INT,
    person_home_ownership VARCHAR(30),
    loan_amnt DECIMAL(12,2),
    loan_intent VARCHAR(50),
    loan_int_rate DECIMAL(5,2),
    loan_percent_income DECIMAL(6,4),
    cb_person_cred_hist_length INT,
    credit_score INT,
    previous_loan_defaults_on_file VARCHAR(10),
    loan_status INT,
    Good_loan VARCHAR(10),
    Good_loan_percent VARCHAR(10),
    Bad_loan VARCHAR(10),
    Bad_Loan_percent VARCHAR(10),
    Total_Loan_Amount DECIMAL(15,2),
    Total_Applications INT,
    Good_Loan_Amount DECIMAL(15,2),
    Bad_Loan_Amount DECIMAL(15,2),
    Good_Loan_Amount_percent VARCHAR(10),
    Bad_Loan_Amount_percent VARCHAR(10),
    Average_Loan_Amount DECIMAL(12,3),
    Average_Interest_Rate DECIMAL(10,5),
    Average_Loan_Percent_Income DECIMAL(10,4),
    Average_Credit_Score DECIMAL(10,2),
    Credit_Score_Range VARCHAR(20),
    Income_range VARCHAR(30),
    Interest_Rate_Range VARCHAR(30)
);
LOAD DATA LOCAL INFILE 'C:/Users/DELL/Desktop/projects/syntexhub project/p4/loan_data_cleaned.csv'
INTO TABLE bank_loan
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- Total Applications --
SELECT COUNT(*) AS Total_Applications 
FROM bank_loan;

-- Total_Loan_Amount--
SELECT SUM(loan_amnt) AS Total_Loan_Amount
FROM bank_loan;

-- Average_loan_Amount--
SELECT AVG(loan_amnt) AS AVG_Loan_Amount
FROM bank_loan;

-- Average_loan_Int_Rate--
SELECT AVG(loan_int_rate) AS AVG_Loan_Interest
FROM bank_loan;

-- Average_Credit_Score--
SELECT AVG(credit_score) AS AVG_credit_score
FROM bank_loan;

-- GOOD LOAN APPLICATIONS--
SELECT COUNT(loan_status) AS Total_good_loan_applications
FROM bank_loan
WHERE loan_status='1';

-- BAD LOAN APPLICATIONS--
SELECT COUNT(loan_status) AS Total_Bad_loan_applications
FROM bank_loan
WHERE loan_status='0';

-- GOOD LOAN AMOUNT--
SELECT SUM(loan_amnt) AS Good_loan_Amount
FROM bank_loan
WHERE loan_status='1';

-- BAD LOAN AMOUNT--
SELECT SUM(loan_amnt) AS Bad_loan_Amount
FROM bank_loan
WHERE loan_status='0';

-- GOOD LOAN PERCENTAGE--
SELECT 
    COUNT(CASE WHEN loan_status = 1 THEN 1 END) * 100.0 / COUNT(*) 
    AS Good_Loan_Percentage
FROM bank_loan;

-- Loan Intent Analysis--
SELECT loan_intent,COUNT(*) AS Total_applications
FROM bank_loan
GROUP BY loan_intent
ORDER BY Total_applications desc;

-- Good vs Bad by Loan Intent--
SELECT loan_intent,loan_status,COUNT(*) AS Good_vs_bad_loan
FROM bank_loan
GROUP BY loan_intent,loan_status
ORDER BY Good_vs_bad_loan desc;

-- Previous Defaults Analysis--
SELECT previous_loan_defaults_on_file,loan_status,COUNT(*) AS Previous_Defaults
FROM bank_loan
GROUP BY previous_loan_defaults_on_file,loan_status
ORDER BY Previous_Defaults desc;

-- FACTORS AFFECTING APPROVEL --

-- Home Ownership vs Loan Status--
SELECT person_home_ownership,loan_status,COUNT(*) AS Home_Ownership_vs_Loan_Status
FROM bank_loan
GROUP BY person_home_ownership,loan_status
ORDER BY  home_Ownership_vs_Loan_Status desc;

-- Income_range vs Loan Status--
SELECT Income_range,loan_status,COUNT(*) AS Income_range_vs_Loan_Status
FROM bank_loan
GROUP BY Income_range,loan_status
ORDER BY  Income_range_vs_Loan_Status desc;

-- Interest_Rate_Range_vs_Loan_Status--
SELECT Interest_Rate_Range,loan_status,COUNT(*) AS Interest_Rate_Range_vs_Loan_Status
FROM bank_loan
GROUP BY Interest_Rate_Range,loan_status
ORDER BY  Interest_Rate_Range_vs_Loan_Status desc;

-- Customer Analysis--

-- Average Income by Loan Status--
SELECT loan_status,AVG(person_income) AS Avg_income_by_loan
FROM bank_loan
GROUP BY loan_status
order by Avg_income_by_loan desc;

-- Average Credit_score by Loan Status--
SELECT loan_status,AVG(credit_score) AS Avg_credit_score_by_loan
FROM bank_loan
GROUP BY loan_status
order by Avg_credit_score_by_loan desc;

-- Average Loan Amount by Loan Status--
SELECT loan_status,AVG(loan_amnt) AS Avg_loan_Amount_by_loan
FROM bank_loan
GROUP BY loan_status
order by Avg_loan_Amount_by_loan desc;

-- Loan Intent with High Applications--
SELECT loan_intent,COUNT(*) AS High_Applications
FROM bank_loan
GROUP BY loan_intent
HAVING COUNT(*)>7000
ORDER BY High_Applications desc;

-- Loan Intent Percentage Contribution--
SELECT loan_intent,round(COUNT(*)/(SELECT COUNT(*) FROM bank_loan)*100,2) AS Percentage_Contribution
FROM bank_loan
GROUP BY loan_intent
ORDER BY Percentage_Contribution desc;

-- KEY INSIGHTS --

-- 1. Total loan applications are 45,000 with a total loan amount of approximately 431.24 million.

-- 2. Good loans represent 22.22% of total applications, while bad loans represent 77.78%.

-- 3. Bad loans account for approximately 74.83% of the total loan amount, indicating high loan risk.

-- 4. Previous loan defaults have a strong relationship with loan status.
-- Applicants with previous defaults are more likely to have bad loans.

-- 5. Loan intent affects loan outcomes.
-- Debt Consolidation and Home Improvement show relatively higher good-loan proportions,
-- while Venture and Education show relatively lower good-loan proportions.

-- 6. Home ownership shows a noticeable relationship with loan status.
-- Renters have a higher proportion of good loans compared with OWN and MORTGAGE categories.

-- 7. Income range shows a noticeable relationship with loan status,
-- but the relationship is not linear across all income groups.

-- 8. Interest rate range shows a strong relationship with loan status.
-- In this dataset, higher interest-rate groups have higher good-loan proportions.

-- 9. Average income, credit score, and loan amount differ between good and bad loan groups,
-- making them useful indicators for customer risk analysis.


-- ACTIONABLE BUSINESS RECOMMENDATIONS --

-- 1. Strengthen credit risk screening by giving higher importance to previous loan default history.

-- 2. Use multiple factors such as credit score, income, loan amount,
-- employment experience, and previous defaults for loan risk assessment.

-- 3. Apply additional risk checks to loan intents with lower good-loan proportions,
-- especially Venture and Education.

-- 4. Use income and home ownership as supporting factors during loan evaluation,
-- rather than relying on a single variable.

-- 5. Monitor loan performance across different interest-rate ranges
-- before making changes to interest-rate policies.

-- 6. Introduce early risk monitoring for customers identified as high-risk
-- to reduce potential bad-loan exposure.

-- 7. Collect additional data such as funded amount, repayment amount,
-- application date, region, and customer ID for deeper future analysis.

-- 8. Build a Power BI risk dashboard to monitor good loans, bad loans,
-- loan intent, previous defaults, income, credit score, and interest-rate segments.