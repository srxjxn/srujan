SELECT c.customer_id, c.name, COUNT(*) AS subscriptions
FROM customers c
JOIN subscriptions s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(*) > 1
ORDER BY c.customer_id;
