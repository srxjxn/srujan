# SQL interview prep (T-Mobile, HackerRank)

A tracker for getting ready for a timed SQL assessment on HackerRank.

| File | What it's for |
|---|---|
| [`PROGRESS.md`](PROGRESS.md) | Checklist of ~120 problems (HackerRank, LeetCode SQL 50, DataLemur), concepts and timed mocks. Tick boxes as you go. |
| [`practice/problems.md`](practice/problems.md) | 10 telecom-style problems with an auto-grader. |
| `prep.py` | `python prep.py check` grades your answers; `python prep.py stats` shows progress. |
| `results.csv` | Every graded attempt with a timestamp. Created on your first check. |

Only Python 3 is needed (SQLite is built in). No database to install.

## Daily loop

1. Do 3–5 problems from `PROGRESS.md` on the site itself, timed. Tick them off, note minutes and anything that tripped you up.
2. Write any mistake worth remembering in the **Mistakes log** at the bottom of `PROGRESS.md`.
3. Work through one telecom problem: write `practice/answers/NN.sql`, run `python prep.py check NN`.
4. Commit: `git add -A && git commit -m "Day N" && git push`. Your commit history is your streak.

## Suggested 2-week plan

| Days | Focus |
|---|---|
| 1–2 | HackerRank basic warm-ups + LeetCode *Select* and *Basic Joins*. Get fast at the MySQL editor. |
| 3–4 | Aggregation, `HAVING`, `CASE WHEN`. LeetCode *Basic Aggregate* and *Sorting and Grouping*. Telecom 01, 07, 08, 09. |
| 5–7 | Window functions (most cited for T-Mobile). DataLemur medium set; telecom 03, 04, 10. |
| 8–9 | Subqueries, CTEs, dates, strings. LeetCode *Subqueries* and *Advanced String*. Telecom 02, 05. |
| 10–11 | HackerRank medium/hard: Occupations (pivot), The Report, Top Competitors, SQL Project Planning, Weather Station 20 (median). Telecom 06. |
| 12–13 | Timed mocks: the HackerRank SQL (Intermediate) and (Advanced) certificates, and all 10 telecom problems in 60 min. |
| 14 | Re-do everything in your Mistakes log. Rest. |

## What's known about T-Mobile's process

Gathered from public candidate reports in Dec 2026 (Glassdoor, Dataford). These are a handful of self-reports, not an official description, and the process varies by team.

- **Data/analyst roles**: roughly recruiter screen → technical assessment → panel → manager/leadership chat, over about 3–5 weeks.
- **SQL focus**: window functions come up repeatedly ("make sure you know window functions"; running totals and rankings). Also join types and when you'd use a self-join, plus how you'd speed up a slow query.
- **Not only code**: panels ask about past projects (be ready to explain a window function you used for real), behavioral STAR stories, and business cases like "a KPI dropped week over week: how do you find out why?"
- **Engineering roles**: candidates report a HackerRank online assessment, and for some roles a third-party first round covering SQL queries alongside coding.
- One guide mentions a SQL exercise done in a shared **document editor** rather than an IDE, so practice writing a query with no autocomplete or "Run" button too.

## HackerRank test-day notes

- Pick **MySQL** unless told otherwise. Date functions: `DATE_FORMAT(d, '%Y-%m')`, `DATEDIFF(a, b)`, `DATE_ADD(d, INTERVAL 90 DAY)`.
- Output is graded by exact rows and order. Match the requested columns and `ORDER BY` exactly.
- Hidden test cases exist: handle NULLs, ties and duplicates even if the sample data doesn't show them.
- Assume it's proctored. HackerRank's Proctor Mode can record webcam/screen, log tab switches and copy-paste, and flag answers that look plagiarised. Keep to one tab and type your own code.
- Do the problem you're surest of first, then build harder ones one CTE at a time and run each step.

## Resources

- **HackerRank SQL track**: hackerrank.com/domains/sql. Same IDE as the test. Its SQL (Basic/Intermediate/Advanced) skill certificates are free timed mocks.
- **LeetCode SQL 50**: leetcode.com/studyplan/top-sql-50. Built-in progress tracking; free.
- **DataLemur**: datalemur.com. Real company interview SQL questions, with good hints; many free.
- **StrataScratch**: stratascratch.com. Large bank of company-tagged questions.
- **SQLBolt**: sqlbolt.com. Interactive refresher if basics feel rusty.
- **Mode SQL tutorial**: mode.com/sql-tutorial. Clear explanation of window functions.
