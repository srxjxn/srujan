# Telecom practice set

Schema and data: [`schema.sql`](schema.sql). Write each answer in `answers/NN.sql`, then run
`python prep.py check` from the `sql-prep` folder. Reference answers are in `solutions/`;
don't open them until you've passed the problem or are truly stuck.

Grading is like HackerRank's: values **and row order** must match. Column names don't matter.
Dialect is SQLite: use `strftime('%Y-%m', d)` for months and `julianday(a) - julianday(b)`
for day differences. On HackerRank pick **MySQL** and use `DATE_FORMAT` / `DATEDIFF` instead.

```
plans(plan_id, plan_name, monthly_price)
customers(customer_id, name, state, signup_date)
subscriptions(sub_id, customer_id, plan_id, start_date, end_date)  -- end_date NULL = active
usage(customer_id, usage_date, data_gb, minutes)
```

| # | Topic | Problem | Output, in this order |
|---|---|---|---|
| 01 | JOIN + GROUP BY | Number of active subscriptions per plan. | `plan_name, active_subs`, most first, ties by `plan_name` |
| 02 | Anti-join | Customers who have **never** used any data (no usage rows, or only rows with `data_gb = 0`). | `customer_id`, ascending |
| 03 | Window: DENSE_RANK | Top 2 data users per state by total data. Ties share a rank, so a state can return more than 2 rows. Customers with no usage are excluded. | `state, customer_id, total_gb`; by state, then total desc, then customer_id |
| 04 | Window: LAG | Each customer's total data per month and the change from their previous month with usage (NULL for their first month). | `customer_id, month ('YYYY-MM'), total_gb, change_gb`; by customer, month |
| 05 | Conditional aggregation | Percentage of all customers who had a subscription end within 90 days of their signup date, rounded to 1 decimal. | `churn_pct` |
| 06 | Gaps and islands | Customers who used data (`data_gb > 0`) on 3 or more consecutive days. | `customer_id`, ascending |
| 07 | Multi-join | Monthly recurring revenue from active subscriptions, per state. | `state, mrr`, highest first |
| 08 | Subquery | Second-highest plan price. | `second_highest` |
| 09 | HAVING | Customers who have had more than one subscription. | `customer_id, name, subscriptions`; by customer_id |
| 10 | Window: running total | For January 2026: total data per day (all customers) and the running total. Only days with usage. | `usage_date, day_gb, running_gb`; by date |

Once you pass all 10, try rewriting 03, 04 and 06 without window functions (correlated
subqueries). Interviewers sometimes ask for that.
