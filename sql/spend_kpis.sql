
-- Total spend across all transactions
SELECT SUM(amount) AS total_spend
FROM transactions;

-- Average spend per customer
SELECT AVG(total_spend) AS avg_spend_per_customer
FROM (
    SELECT customer_id, SUM(amount) AS total_spend
    FROM transactions
    GROUP BY customer_id
);

-- Spend by merchant category
SELECT merchant_category, SUM(amount) AS total_spend
FROM transactions
GROUP BY merchant_category
ORDER BY total_spend DESC;

-- Monthly spend trend
SELECT year, month, SUM(amount) AS monthly_spend
FROM transactions
GROUP BY year, month
ORDER BY year, month;

-- Top 10 highest-spending customers
SELECT customer_id, SUM(amount) AS total_spend
FROM transactions
GROUP BY customer_id
ORDER BY total_spend DESC
LIMIT 10;
