SELECT p.plan_name, COUNT(*) AS active_subs
FROM subscriptions s
JOIN plans p ON p.plan_id = s.plan_id
WHERE s.end_date IS NULL
GROUP BY p.plan_name
ORDER BY active_subs DESC, p.plan_name;
