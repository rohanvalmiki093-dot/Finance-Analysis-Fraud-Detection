CREATE DATABASE finance_analytics;
use finance_analytics;

SELECT transaction_id, COUNT(*) AS duplicate_count
FROM finance_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_rows,
    SUM(transaction_id IS NULL) AS missing_transaction_id,
    SUM(transaction_date IS NULL) AS missing_date,
    SUM(account_id IS NULL) AS missing_account_id,
    SUM(customer_id IS NULL) AS missing_customer_id
FROM finance_transactions;

SELECT DISTINCT transaction_type
FROM finance_transactions;

SELECT
    MIN(transaction_date) AS first_date,
    MAX(transaction_date) AS last_date
FROM finance_transactions;

SELECT COUNT(*) FROM finance_transactions;

SELECT transaction_id, COUNT(*) AS duplicate_count
FROM finance_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT *
FROM finance_transactions
WHERE transaction_id IN (
    SELECT transaction_id
    FROM finance_transactions
    GROUP BY transaction_id
    HAVING COUNT(*) > 1

SELECT *
FROM finance_transactions
WHERE transaction_id IN (
    SELECT transaction_id
    FROM finance_transactions
    GROUP BY transaction_id
    HAVING COUNT(*) > 1
)
ORDER BY transaction_id;

SELECT 1;
SELECT transaction_id, COUNT(*) AS duplicate_count
FROM finance_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT *
FROM finance_transactions
WHERE transaction_id = 'T00000009';

DESCRIBE finance_transactions;


SELECT
    COUNT(*) AS total_records,
    SUM(transaction_id IS NULL) AS missing_transaction_id,
    SUM(transaction_date IS NULL) AS missing_date,
    SUM(account_id IS NULL) AS missing_account_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(transaction_type IS NULL) AS missing_type,
    SUM(channel IS NULL) AS missing_channel,
    SUM(merchant_category IS NULL) AS missing_category,
    SUM(amount IS NULL) AS missing_amount,
    SUM(fee_amount IS NULL) AS missing_fee,
    SUM(tax_amount IS NULL) AS missing_tax,
    SUM(currency IS NULL) AS missing_currency,
    SUM(transaction_status IS NULL) AS missing_status,
    SUM(is_fraud IS NULL) AS missing_fraud,
    SUM(risk_score IS NULL) AS missing_risk_score,
    SUM(reference_no IS NULL) AS missing_reference
FROM finance_transactions;


SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM finance_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


DESCRIBE finance_transactions;


USE finance_analytics;

SELECT *
FROM finance_transactions
WHERE transaction_id IN (
    SELECT transaction_id
    FROM (
        SELECT transaction_id
        FROM finance_transactions
        GROUP BY transaction_id
        HAVING COUNT(*) > 1
    ) AS duplicates
)
ORDER BY transaction_id;


SELECT
    transaction_id,
    COUNT(*) AS total_count,
    COUNT(DISTINCT CONCAT_WS('|',
        transaction_date,
        account_id,
        customer_id,
        transaction_type,
        channel,
        merchant_category,
        amount,
        fee_amount,
        tax_amount,
        currency,
        transaction_status,
        is_fraud,
        risk_score,
        reference_no
    )) AS unique_versions
FROM finance_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


SELECT *
FROM finance_transactions
WHERE transaction_id = 'T00000009';


SELECT
    COUNT(DISTINCT transaction_date) AS date_versions,
    COUNT(DISTINCT account_id) AS account_versions,
    COUNT(DISTINCT customer_id) AS customer_versions,
    COUNT(DISTINCT transaction_type) AS type_versions,
    COUNT(DISTINCT channel) AS channel_versions,
    COUNT(DISTINCT merchant_category) AS category_versions,
    COUNT(DISTINCT amount) AS amount_versions,
    COUNT(DISTINCT fee_amount) AS fee_versions,
    COUNT(DISTINCT tax_amount) AS tax_versions,
    COUNT(DISTINCT currency) AS currency_versions,
    COUNT(DISTINCT transaction_status) AS status_versions,
    COUNT(DISTINCT is_fraud) AS fraud_versions,
    COUNT(DISTINCT risk_score) AS risk_versions,
    COUNT(DISTINCT reference_no) AS reference_versions
FROM finance_transactions
WHERE transaction_id = 'T00000009';

SELECT
    COUNT(DISTINCT transaction_date) AS date_versions,
    COUNT(DISTINCT account_id) AS account_versions,
    COUNT(DISTINCT customer_id) AS customer_versions,
    COUNT(DISTINCT transaction_type) AS type_versions,
    COUNT(DISTINCT channel) AS channel_versions,
    COUNT(DISTINCT merchant_category) AS category_versions,
    COUNT(DISTINCT amount) AS amount_versions,
    COUNT(DISTINCT fee_amount) AS fee_versions,
    COUNT(DISTINCT tax_amount) AS tax_versions,
    COUNT(DISTINCT currency) AS currency_versions,
    COUNT(DISTINCT transaction_status) AS status_versions,
    COUNT(DISTINCT is_fraud) AS fraud_versions,
    COUNT(DISTINCT risk_score) AS risk_versions,
    COUNT(DISTINCT reference_no) AS reference_versions
FROM finance_transactions
WHERE transaction_id = 'T00000009';


SELECT
    COUNT(DISTINCT merchant_category) AS category_versions,
    COUNT(DISTINCT amount) AS amount_versions,
    COUNT(DISTINCT fee_amount) AS fee_versions,
    COUNT(DISTINCT tax_amount) AS tax_versions,
    COUNT(DISTINCT currency) AS currency_versions,
    COUNT(DISTINCT transaction_status) AS status_versions,
    COUNT(DISTINCT is_fraud) AS fraud_versions,
    COUNT(DISTINCT risk_score) AS risk_versions,
    COUNT(DISTINCT reference_no) AS reference_versions
FROM finance_transactions
WHERE transaction_id = 'T00000009';


USE finance_analytics;

-- 1. Transaction type analysis
SELECT transaction_type, COUNT(*) AS total
FROM finance_transactions
GROUP BY transaction_type;

-- 2. Transaction status analysis
SELECT transaction_status, COUNT(*) AS total
FROM finance_transactions
GROUP BY transaction_status;

-- 3. Fraud analysis
SELECT is_fraud, COUNT(*) AS total
FROM finance_transactions
GROUP BY is_fraud;

-- 4. Total transaction amount
SELECT
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount
FROM finance_transactions;


-- 1. Top 10 customers by transaction count
SELECT customer_id, COUNT(*) AS total_transactions
FROM finance_transactions
GROUP BY customer_id
ORDER BY total_transactions DESC
LIMIT 10;

-- 2. Top 10 customers by transaction amount
SELECT customer_id, SUM(amount) AS total_amount
FROM finance_transactions
GROUP BY customer_id
ORDER BY total_amount DESC
LIMIT 10;

-- 3. Transaction amount by type
SELECT transaction_type,
       COUNT(*) AS total_transactions,
       SUM(amount) AS total_amount
FROM finance_transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;

-- 4. Fraud transaction summary
SELECT is_fraud,
       COUNT(*) AS total_transactions,
       SUM(amount) AS total_amount
FROM finance_transactions
GROUP BY is_fraud;


-- 1. Monthly transaction analysis
SELECT
    LEFT(transaction_date, 7) AS month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM finance_transactions
GROUP BY LEFT(transaction_date, 7)
ORDER BY month;

-- 2. Channel-wise transaction analysis
SELECT
    channel,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM finance_transactions
GROUP BY channel
ORDER BY total_amount DESC;

-- 3. Merchant category analysis
SELECT
    merchant_category,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM finance_transactions
GROUP BY merchant_category
ORDER BY total_amount DESC;


CREATE OR REPLACE VIEW transaction_summary AS
SELECT
    transaction_type,
    transaction_status,
    is_fraud,
    channel,
    merchant_category,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount
FROM finance_transactions
GROUP BY
    transaction_type,
    transaction_status,
    is_fraud,
    channel,
    merchant_category;

SELECT * FROM transaction_summary;
