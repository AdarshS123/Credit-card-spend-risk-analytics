
-- High-risk customer identification
SELECT 
    c.customer_id,
    c.card_type,
    c.income_group,
    c.age_group,
    SUM(t.is_high_risk_category) AS high_risk_txn_count,
    SUM(t.is_night_transaction) AS night_txn_count,
    SUM(t.is_large_transaction) AS large_txn_count,
    SUM(t.delinquency_flag) AS delinquency_events,
    CASE 
        WHEN SUM(t.delinquency_flag) > 0 THEN 'Very High Risk'
        WHEN SUM(t.is_high_risk_category) > 10 THEN 'High Risk'
        WHEN SUM(t.is_night_transaction) > 15 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_segment
FROM transactions t
JOIN customers c ON c.customer_id = t.customer_id
GROUP BY c.customer_id;

-- Delinquency analysis
SELECT 
    customer_id,
    COUNT(*) AS delinquency_events,
    SUM(amount) AS spend_during_delinquency
FROM transactions
WHERE delinquency_flag = 1
GROUP BY customer_id
ORDER BY delinquency_events DESC;

-- Spend spike detection
WITH monthly AS (
    SELECT 
        customer_id,
        year,
        month,
        SUM(amount) AS monthly_spend
    FROM transactions
    GROUP BY customer_id, year, month
),
avg_spend AS (
    SELECT 
        customer_id,
        AVG(monthly_spend) AS avg_monthly_spend
    FROM monthly
    GROUP BY customer_id
)
SELECT 
    m.customer_id,
    m.year,
    m.month,
    m.monthly_spend,
    a.avg_monthly_spend,
    CASE 
        WHEN m.monthly_spend > 3 * a.avg_monthly_spend THEN 1
        ELSE 0
    END AS spike_flag
FROM monthly m
JOIN avg_spend a ON m.customer_id = a.customer_id
WHERE spike_flag = 1;

-- Risk by income group
SELECT 
    c.income_group,
    SUM(t.is_high_risk_category) AS high_risk_txns,
    SUM(t.delinquency_flag) AS delinquency_events,
    COUNT(DISTINCT c.customer_id) AS customers
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.income_group
ORDER BY high_risk_txns DESC; 

-- Risk by card type
SELECT 
    c.card_type,
    SUM(t.is_high_risk_category) AS high_risk_txns,
    SUM(t.delinquency_flag) AS delinquency_events
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.card_type;
