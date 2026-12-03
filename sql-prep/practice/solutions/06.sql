-- Gaps and islands: in a run of consecutive days, (date - row_number) is constant.
WITH days AS (
  SELECT DISTINCT customer_id, usage_date
  FROM usage
  WHERE data_gb > 0
), grouped AS (
  SELECT customer_id,
         julianday(usage_date)
           - ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY usage_date) AS grp
  FROM days
)
SELECT DISTINCT customer_id
FROM grouped
GROUP BY customer_id, grp
HAVING COUNT(*) >= 3
ORDER BY customer_id;
