CREATE TABLE loans (
    customer_id INT,
    customer_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    employment_type VARCHAR(50),
    monthly_income DECIMAL(12,2),
    credit_score INT,
    loan_amount DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    loan_tenure_months INT,
    emi DECIMAL(12,2),
    loan_purpose VARCHAR(100),
    loan_status VARCHAR(50),
    default_flag INT,
    application_date DATE,
    approval_status VARCHAR(50),
    repayment_behavior VARCHAR(50),
    late_payments INT,
    existing_loans INT,
    debt_to_income_ratio DECIMAL(5,2),
    bank_balance DECIMAL(12,2),
    device_type VARCHAR(50),
    customer_segment VARCHAR(50)
);
SELECT COUNT(*) AS total_customers
FROM loans;

SELECT SUM(loan_amount) AS total_loan_amount
FROM loans;

SELECT AVG(credit_score) AS avg_credit_score
FROM loans;

SELECT gender, COUNT(*) AS total
FROM loans
GROUP BY gender;

SELECT employment_type, COUNT(*) AS total
FROM loans
GROUP BY employment_type;

SELECT city, COUNT(*) AS total_loans
FROM loans
GROUP BY city
ORDER BY total_loans DESC;

SELECT 
    (SUM(default_flag) * 100.0 / COUNT(*)) AS default_rate
FROM loans;

SELECT AVG(credit_score) AS avg_default_credit_score
FROM loans
WHERE default_flag = 1;

SELECT customer_name,
       credit_score,
       loan_amount,
       late_payments
FROM loans
WHERE credit_score < 600
AND late_payments > 3;

SELECT 
SUM((loan_amount * interest_rate/100)) AS expected_revenue
FROM loans;

SELECT AVG(emi) AS average_emi
FROM loans;

SELECT loan_purpose,
       COUNT(*) AS total_customers,
       SUM(default_flag) AS defaulters,
       ROUND(SUM(default_flag)*100.0/COUNT(*),2) AS default_rate
FROM loans
GROUP BY loan_purpose
ORDER BY default_rate DESC;

SELECT 
ROUND(
SUM(CASE WHEN approval_status='Approved' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS approval_rate
FROM loans;

