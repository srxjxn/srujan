SELECT c.customer_id
FROM customers c
LEFT JOIN usage u ON u.customer_id = c.customer_id AND u.data_gb > 0
WHERE u.customer_id IS NULL
ORDER BY c.customer_id;
