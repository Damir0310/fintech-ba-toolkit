/*
Business purpose:
  Produce paid subscription retention by first-paid cohort and month number.

Assumed columns:
  subscriptions(id, user_id, started_at, ended_at, is_test)
  payments(id, user_id, status, succeeded_at, amount_minor, is_test)

Definition:
  Cohort month is the user's first successful positive-value payment month.
  A user is retained in month N when any non-test subscription overlaps that
  cohort-relative calendar month. Month 0 is the acquisition month.
  $1 controls the displayed horizon (for example, 12).
*/
WITH first_paid AS (
    SELECT
        p.user_id,
        date_trunc('month', MIN(p.succeeded_at)) AS cohort_month
    FROM payments AS p
    WHERE p.status = 'succeeded'
      AND p.amount_minor > 0
      AND COALESCE(p.is_test, false) = false
    GROUP BY p.user_id
),
cohort_sizes AS (
    SELECT cohort_month, COUNT(*) AS cohort_users
    FROM first_paid
    GROUP BY cohort_month
),
month_numbers AS (
    SELECT generate_series(0, CAST($1 AS integer)) AS month_number
),
retained AS (
    SELECT
        fp.cohort_month,
        mn.month_number,
        COUNT(DISTINCT fp.user_id) AS retained_users
    FROM first_paid AS fp
    CROSS JOIN month_numbers AS mn
    WHERE EXISTS (
        SELECT 1
        FROM subscriptions AS s
        WHERE s.user_id = fp.user_id
          AND COALESCE(s.is_test, false) = false
          AND s.started_at < fp.cohort_month
                             + (mn.month_number + 1) * interval '1 month'
          AND (s.ended_at IS NULL
               OR s.ended_at > fp.cohort_month
                                 + mn.month_number * interval '1 month')
    )
    GROUP BY fp.cohort_month, mn.month_number
)
SELECT
    cs.cohort_month::date AS cohort_month,
    r.month_number,
    cs.cohort_users,
    r.retained_users,
    ROUND(
        100.0 * r.retained_users / NULLIF(cs.cohort_users, 0),
        2
    ) AS retention_rate_pct
FROM retained AS r
JOIN cohort_sizes AS cs USING (cohort_month)
ORDER BY cs.cohort_month, r.month_number;
