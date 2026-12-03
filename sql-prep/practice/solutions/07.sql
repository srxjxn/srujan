SELECT c.state, SUM(p.monthly_price) AS mrr
FROM subscriptions s
JOIN customers c ON c.customer_id = s.customer_id
JOIN plans p     ON p.plan_id = s.plan_id
WHERE s.end_date IS NULL
GROUP BY c.state
ORDER BY mrr DESC;
