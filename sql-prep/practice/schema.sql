-- Telecom practice database (SQLite). Loaded fresh into memory for every check.

CREATE TABLE plans (
  plan_id       INTEGER PRIMARY KEY,
  plan_name     TEXT NOT NULL,
  monthly_price REAL NOT NULL
);

CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  name        TEXT NOT NULL,
  state       TEXT NOT NULL,
  signup_date TEXT NOT NULL            -- 'YYYY-MM-DD'
);

CREATE TABLE subscriptions (
  sub_id      INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  plan_id     INTEGER NOT NULL REFERENCES plans(plan_id),
  start_date  TEXT NOT NULL,
  end_date    TEXT                     -- NULL = still active
);

CREATE TABLE usage (
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  usage_date  TEXT NOT NULL,
  data_gb     REAL NOT NULL,
  minutes     INTEGER NOT NULL
);

INSERT INTO plans VALUES
  (1, 'Essentials', 60.00),
  (2, 'Go5G',       75.00),
  (3, 'Go5G Plus',  90.00);

INSERT INTO customers VALUES
  (1,  'Ava',    'WA', '2026-01-05'),
  (2,  'Ben',    'WA', '2026-01-20'),
  (3,  'Cara',   'WA', '2026-02-02'),
  (4,  'Dev',    'WA', '2026-02-14'),
  (5,  'Eli',    'TX', '2026-01-10'),
  (6,  'Fay',    'TX', '2026-03-01'),
  (7,  'Gus',    'TX', '2026-03-15'),
  (8,  'Hana',   'KS', '2026-01-25'),
  (9,  'Ivan',   'KS', '2026-02-20'),
  (10, 'Jade',   'KS', '2026-04-01');

INSERT INTO subscriptions VALUES
  (1,  1,  2, '2026-01-05', NULL),
  (2,  2,  1, '2026-01-20', '2026-03-10'),   -- churned at 49 days
  (3,  2,  3, '2026-03-10', NULL),           -- ...then came back on a new plan
  (4,  3,  3, '2026-02-02', NULL),
  (5,  4,  1, '2026-02-14', '2026-08-01'),   -- churned after 90 days
  (6,  5,  2, '2026-01-10', NULL),
  (7,  6,  2, '2026-03-01', '2026-04-15'),   -- churned at 45 days
  (8,  7,  3, '2026-03-15', NULL),
  (9,  8,  1, '2026-01-25', NULL),
  (10, 9,  2, '2026-02-20', '2026-05-01'),   -- churned at 70 days
  (11, 10, 1, '2026-04-01', NULL);

INSERT INTO usage VALUES
  -- Ava: 4 days in a row in Jan, more in Feb and Mar
  (1, '2026-01-06', 2.0, 30), (1, '2026-01-07', 1.5, 12), (1, '2026-01-08', 3.0, 45), (1, '2026-01-09', 0.5, 5),
  (1, '2026-02-10', 4.0, 60), (1, '2026-03-11', 6.0, 20),
  -- Ben: two separate days (not consecutive)
  (2, '2026-01-22', 1.0, 10), (2, '2026-01-25', 2.0, 15), (2, '2026-03-12', 5.0, 40),
  -- Cara: heavy user, 3 days in a row in Feb
  (3, '2026-02-03', 8.0, 90), (3, '2026-02-04', 7.5, 80), (3, '2026-02-05', 9.0, 70), (3, '2026-03-02', 10.0, 100),
  -- Dev: calls only, never any data
  (4, '2026-02-15', 0.0, 120), (4, '2026-02-16', 0.0, 95),
  -- Eli: two consecutive days only, then a gap
  (5, '2026-01-11', 3.0, 20), (5, '2026-01-12', 3.0, 25), (5, '2026-01-20', 1.0, 5), (5, '2026-02-11', 2.5, 30),
  -- Fay: a zero-data day breaks her streak
  (6, '2026-03-02', 1.0, 10), (6, '2026-03-03', 0.0, 40), (6, '2026-03-04', 1.0, 10),
  -- Gus
  (7, '2026-03-16', 5.0, 50), (7, '2026-04-16', 4.0, 45),
  -- Hana: 3 days in a row
  (8, '2026-01-26', 0.5, 5), (8, '2026-01-27', 0.5, 5), (8, '2026-01-28', 0.5, 5), (8, '2026-02-26', 1.5, 10),
  -- Ivan
  (9, '2026-02-21', 2.0, 30), (9, '2026-03-21', 1.0, 15);
  -- Jade (10) has no usage rows at all
