-- 1. Overall KPI check
SELECT
    COUNT(*) AS total_transactions,
    SUM(`Is Laundering`) AS suspicious_transactions,
    100.0 * SUM(`Is Laundering`) / COUNT(*) AS suspicious_percentage
FROM transactions;

-- 2. Suspicious rate by payment format
SELECT
    `Payment format` AS payment_format,
    COUNT(*) AS total_transactions,
    SUM(`Is Laundering`) AS suspicious_transactions,
    100.0 * SUM(`Is Laundering`) / COUNT(*) AS suspicious_percentage
FROM transactions
GROUP BY `Payment format`
ORDER BY suspicious_percentage DESC;

-- 3. Suspicious rate by receiving currency
SELECT
    `Receiving currency` AS receiving_currency,
    COUNT(*) AS total_transactions,
    SUM(`Is Laundering`) AS suspicious_transactions,
    100.0 * SUM(`Is Laundering`) / COUNT(*) AS suspicious_percentage
FROM transactions
GROUP BY `Receiving currency`
ORDER BY suspicious_percentage DESC;

-- 4. Transaction count by payment currency
SELECT
    `Payment currency` AS payment_currency,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY `Payment currency`
ORDER BY total_transactions DESC;

-- 5. Daily suspicious-rate trend
SELECT
    DATE(`Timestamp`) AS transaction_date,
    COUNT(*) AS total_transactions,
    SUM(`Is Laundering`) AS suspicious_transactions,
    100.0 * SUM(`Is Laundering`) / COUNT(*) AS suspicious_percentage
FROM transactions
GROUP BY DATE(`Timestamp`)
ORDER BY transaction_date;

-- 6. Accounts with the most suspicious transactions
SELECT
    t.`Account` AS account,
    COUNT(*) AS total_transactions,
    SUM(t.`Is Laundering`) AS suspicious_transactions,
    100.0 * SUM(t.`Is Laundering`) / COUNT(*) AS suspicious_percentage
FROM transactions t
JOIN (
    SELECT `Account`
    FROM transactions
    WHERE `Is Laundering` = 1
    GROUP BY `Account`
    ORDER BY COUNT(*) DESC
    LIMIT 10
) top_accounts ON t.`Account` = top_accounts.`Account`
GROUP BY t.`Account`
ORDER BY suspicious_transactions DESC;
