ALTER TABLE credit_card_transactions
ADD COLUMN age INTEGER,
ADD COLUMN hour INTEGER;

SELECT COUNT(*) AS total_records
FROM credit_card_transactions;

SELECT
    is_fraud,
    COUNT(*) AS total_transactions
FROM credit_card_transactions
GROUP BY is_fraud
ORDER BY is_fraud;

SELECT
    COUNT(*) FILTER (WHERE amt IS NULL) AS missing_amount,
    COUNT(*) FILTER (WHERE category IS NULL) AS missing_category,
    COUNT(*) FILTER (WHERE merchant IS NULL) AS missing_merchant,
    COUNT(*) FILTER (WHERE age IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE hour IS NULL) AS missing_hour
FROM credit_card_transactions;


select
     trans_num,
	 count(*) as duplicate_count
from credit_card_transactions
group by trans_num
having count(*) >1;

--what is the total number of transactions?
select count(*) as total_transaction
from credit_card_transactions;

-- what is the total number of the fraudulent transaction?
select count(*) as total_transaction
from credit_card_transactions
where is_fraud = 1;

--What is the total number of legitimate transactions?
SELECT COUNT(*) AS legitimate_transactions
FROM credit_card_transactions
WHERE is_fraud = 0;

--What is the overall fraud percentage?
SELECT
    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*), 2
    ) AS fraud_percentage
FROM credit_card_transactions;

--What is the total transaction amount and fraudulent transaction amount?
SELECT
    ROUND(SUM(amt), 2) AS total_transaction_amount,

    ROUND(
        SUM(CASE
            WHEN is_fraud = 1 THEN amt
            ELSE 0
        END), 2
    ) AS fraud_transaction_amount,

    ROUND(
        SUM(CASE
            WHEN is_fraud = 0 THEN amt
            ELSE 0
        END), 2
    ) AS legitimate_transaction_amount

FROM credit_card_transactions;

--Category-wise fraud analysis 

--Which transaction categories have the highest fraud rate?
SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,

    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*), 2
    ) AS fraud_rate

FROM credit_card_transactions
GROUP BY category
ORDER BY fraud_rate DESC;

SELECT
    category,
    COUNT(*) AS fraud_transactions
FROM credit_card_transactions
WHERE is_fraud = 1
GROUP BY category
ORDER BY fraud_transactions DESC
LIMIT 5;

--Time-based fraud analysis

--At what time does fraud happen most frequently?
SELECT
    hour,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,

    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*), 2
    ) AS fraud_rate

FROM credit_card_transactions
GROUP BY hour
ORDER BY fraud_rate DESC;

SELECT
    hour,
    COUNT(*) AS fraud_transactions
FROM credit_card_transactions
WHERE is_fraud = 1
GROUP BY hour
ORDER BY fraud_transactions DESC
LIMIT 5;

--Age-wise fraud analysis

--Which customer age groups have higher fraud rates?
SELECT
    CASE
        WHEN age < 20 THEN 'Below 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,

    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,

    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*), 2
    ) AS fraud_rate

FROM credit_card_transactions
WHERE age >= 0
GROUP BY age_group
ORDER BY fraud_rate DESC;

--Location-wise fraud analysis

--Which states have the highest fraudulent transactions?
SELECT
    state,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,

    ROUND(
        100.0 * SUM(is_fraud) / COUNT(*), 2
    ) AS fraud_rate

FROM credit_card_transactions
GROUP BY state
ORDER BY fraud_rate DESC
LIMIT 10;

SELECT
    city,
    state,
    COUNT(*) AS fraud_transactions,
    ROUND(SUM(amt), 2) AS fraud_amount

FROM credit_card_transactions
WHERE is_fraud = 1
GROUP BY city, state
ORDER BY fraud_transactions DESC
LIMIT 10;

--Merchant-wise fraud analysis

--Which merchants are associated with the highest number of fraudulent transactions?
SELECT
    merchant,
    COUNT(*) AS fraud_transactions,
    ROUND(SUM(amt), 2) AS fraud_amount

FROM credit_card_transactions
WHERE is_fraud = 1
GROUP BY merchant
ORDER BY fraud_transactions DESC
LIMIT 10;

--Transaction amount analysis

--How do fraudulent and legitimate transaction amounts differ?
SELECT
    CASE
        WHEN is_fraud = 1 THEN 'Fraud'
        ELSE 'Legitimate'
    END AS transaction_type,

    COUNT(*) AS total_transactions,
    ROUND(AVG(amt), 2) AS average_amount,
    ROUND(MIN(amt), 2) AS minimum_amount,
    ROUND(MAX(amt), 2) AS maximum_amount

FROM credit_card_transactions
GROUP BY is_fraud;

