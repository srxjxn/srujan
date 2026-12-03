WITH monthly AS (
  SELECT customer_id, strftime('%Y-%m', usage_date) AS month, SUM(data_gb) AS total_gb
  FROM usage
  GROUP BY customer_id, month
)
SELECT customer_id, month, total_gb,
       total_gb - LAG(total_gb) OVER (PARTITION BY customer_id ORDER BY month) AS change_gb
FROM monthly
ORDER BY customer_id, month;
