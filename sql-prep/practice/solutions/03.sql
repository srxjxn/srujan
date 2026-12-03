WITH totals AS (
  SELECT c.state, c.customer_id, SUM(u.data_gb) AS total_gb
  FROM customers c
  JOIN usage u ON u.customer_id = c.customer_id
  GROUP BY c.state, c.customer_id
), ranked AS (
  SELECT *, DENSE_RANK() OVER (PARTITION BY state ORDER BY total_gb DESC) AS rk
  FROM totals
)
SELECT state, customer_id, total_gb
FROM ranked
WHERE rk <= 2
ORDER BY state, total_gb DESC, customer_id;
