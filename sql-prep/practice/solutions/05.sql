-- 100.0, not 100: integer division would truncate.
SELECT ROUND(100.0 * COUNT(DISTINCT CASE
         WHEN julianday(s.end_date) - julianday(c.signup_date) <= 90 THEN c.customer_id END)
       / COUNT(DISTINCT c.customer_id), 1) AS churn_pct
FROM customers c
LEFT JOIN subscriptions s ON s.customer_id = c.customer_id;
