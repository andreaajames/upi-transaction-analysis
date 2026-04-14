create database UPI;
use UPI;
CREATE TABLE transactions (
    transaction_id VARCHAR(50),
    timestamp DATETIME,
    transaction_type VARCHAR(50),
    merchant_category VARCHAR(100),
    amount FLOAT,
    status VARCHAR(20),
    sender_age_group VARCHAR(20),
    receiver_age_group VARCHAR(20),
    sender_state VARCHAR(50),
    sender_bank VARCHAR(50),
    receiver_bank VARCHAR(50),
    device_type VARCHAR(20),
    network_type VARCHAR(20),
    fraud_flag INT,
    hour_of_day INT,
    day_of_week VARCHAR(20),
    is_weekend INT
);


-- Total transactions
SELECT COUNT(*) FROM transactions;

-- Fraud rate
SELECT 
  COUNT(CASE WHEN fraud_flag = 1 THEN 1 END)*100.0 / COUNT(*) AS fraud_rate
FROM transactions;

-- Fraud by device
SELECT device_type, COUNT(*) 
FROM transactions
WHERE fraud_flag = 1
GROUP BY device_type;

-- Transactions by hour
SELECT hour_of_day, COUNT(*) 
FROM transactions
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- State-wise transactions
SELECT sender_state, COUNT(*) 
FROM transactions
GROUP BY sender_state
ORDER BY COUNT(*) DESC;

-- High-value fraud transactions
SELECT * 
FROM transactions
WHERE amount > 10000 AND fraud_flag = 1;

SELECT COUNT(*) AS total_transactions FROM transactions;
SELECT SUM(amount) AS total_amount FROM transactions;
SELECT * FROM transactions LIMIT 10;
drop table transactions;


CREATE TABLE transactions (
    transaction_id VARCHAR(50),
    timestamp VARCHAR(50),  -- IMPORTANT CHANGE
    transaction_type VARCHAR(50),
    merchant_category VARCHAR(100),
    amount FLOAT,
    status VARCHAR(20),
    sender_age_group VARCHAR(20),
    receiver_age_group VARCHAR(20),
    sender_state VARCHAR(50),
    sender_bank VARCHAR(50),
    receiver_bank VARCHAR(50),
    device_type VARCHAR(20),
    network_type VARCHAR(20),
    fraud_flag INT,
    hour_of_day INT,
    day_of_week VARCHAR(20),
    is_weekend INT
);

UPDATE transactions
SET timestamp = STR_TO_DATE(timestamp, '%d-%m-%Y %H:%i');
SELECT COUNT(*) FROM transactions;
SELECT * FROM transactions LIMIT 5;