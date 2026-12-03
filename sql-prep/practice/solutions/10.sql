WITH daily AS (
  SELECT usage_date, SUM(data_gb) AS day_gb
  FROM usage
  WHERE usage_date BETWEEN '2026-01-01' AND '2026-01-31'
  GROUP BY usage_date
)
SELECT usage_date, day_gb,
       SUM(day_gb) OVER (ORDER BY usage_date) AS running_gb
FROM daily
ORDER BY usage_date;
