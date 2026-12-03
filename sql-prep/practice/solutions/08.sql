SELECT MAX(monthly_price) AS second_highest
FROM plans
WHERE monthly_price < (SELECT MAX(monthly_price) FROM plans);
