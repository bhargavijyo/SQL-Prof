-- Clinic Management System Queries

-- 1. Find the revenue we got from each sales channel in a given year
-- Assuming year is 2021
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;

-- 2. Find top 10 the most valuable customers for a given year
-- Assuming year is 2021
SELECT uid, SUM(amount) AS total_amount
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_amount DESC
LIMIT 10;

-- 3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
-- Assuming year is 2021
WITH monthly_revenue AS (
    SELECT strftime('%m', datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%m', datetime)
),
monthly_expense AS (
    SELECT strftime('%m', datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%m', datetime)
)
SELECT mr.month,
       COALESCE(mr.revenue, 0) AS revenue,
       COALESCE(me.expense, 0) AS expense,
       (COALESCE(mr.revenue, 0) - COALESCE(me.expense, 0)) AS profit,
       CASE WHEN (COALESCE(mr.revenue, 0) - COALESCE(me.expense, 0)) > 0 THEN 'profitable' ELSE 'not-profitable' END AS status
FROM monthly_revenue mr
LEFT JOIN monthly_expense me ON mr.month = me.month
ORDER BY mr.month;

-- 4. For each city find the most profitable clinic for a given month
-- Assuming month is 9 (September) and year 2021
WITH clinic_profit AS (
    SELECT c.city, c.cid, c.clinic_name,
           (COALESCE(SUM(cs.amount), 0) - COALESCE(SUM(e.amount), 0)) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid AND strftime('%m', cs.datetime) = '09' AND strftime('%Y', cs.datetime) = '2021'
    LEFT JOIN expenses e ON c.cid = e.cid AND strftime('%m', e.datetime) = '09' AND strftime('%Y', e.datetime) = '2021'
    GROUP BY c.city, c.cid, c.clinic_name
),
ranked_clinics AS (
    SELECT city, cid, clinic_name, profit,
           ROW_NUMBER() OVER (PARTITION BY city ORDER BY profit DESC) AS rn
    FROM clinic_profit
)
SELECT city, cid, clinic_name, profit
FROM ranked_clinics
WHERE rn = 1;

-- 5. For each state find the second least profitable clinic for a given month
-- Assuming month is 9 (September) and year 2021
WITH clinic_profit AS (
    SELECT c.state, c.cid, c.clinic_name,
           (COALESCE(SUM(cs.amount), 0) - COALESCE(SUM(e.amount), 0)) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid AND strftime('%m', cs.datetime) = '09' AND strftime('%Y', cs.datetime) = '2021'
    LEFT JOIN expenses e ON c.cid = e.cid AND MONTH(e.datetime) = 9 AND YEAR(e.datetime) = 2021
    GROUP BY c.state, c.cid, c.clinic_name
),
ranked_clinics AS (
    SELECT state, cid, clinic_name, profit,
           ROW_NUMBER() OVER (PARTITION BY state ORDER BY profit ASC) AS rn
    FROM clinic_profit
)
SELECT state, cid, clinic_name, profit
FROM ranked_clinics
WHERE rn = 2;