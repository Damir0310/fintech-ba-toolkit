/*
Business purpose:
  Measure monthly customer/logo churn: customers active at the start of a month
  whose final active subscription ends during that month.

Assumed columns:
  subscriptions(id, user_id, started_at, ended_at, is_test)

Notes:
  - A user with another subscription extending beyond month end is not churned.
  - New users acquired during the month are excluded from the denominator.
  - $1 and $2 identify inclusive reporting months.
*/
WITH months AS (
    SELECT generate_series(
        date_trunc('month', CAST($1 AS date)),
        date_trunc('month', CAST($2 AS date)),
        interval '1 month'
    ) AS month_start
),
starting_customers AS (
    SELECT DISTINCT
        m.month_start,
        s.user_id
    FROM months AS m
    JOIN subscriptions AS s
      ON s.started_at < m.month_start
     AND (s.ended_at IS NULL OR s.ended_at > m.month_start)
     AND COALESCE(s.is_test, false) = false
),
churned_customers AS (
    SELECT
        sc.month_start,
        sc.user_id
    FROM starting_customers AS sc
    WHERE NOT EXISTS (
        SELECT 1
        FROM subscriptions AS s2
        WHERE s2.user_id = sc.user_id
          AND COALESCE(s2.is_test, false) = false
          AND s2.started_at < sc.month_start + interval '1 month'
          AND (s2.ended_at IS NULL
               OR s2.ended_at >= sc.month_start + interval '1 month')
    )
)
SELECT
    sc.month_start::date AS month,
    COUNT(DISTINCT sc.user_id) AS customers_at_start,
    COUNT(DISTINCT cc.user_id) AS churned_customers,
    ROUND(
        100.0 * COUNT(DISTINCT cc.user_id)
        / NULLIF(COUNT(DISTINCT sc.user_id), 0),
        2
    ) AS customer_churn_rate_pct
FROM starting_customers AS sc
LEFT JOIN churned_customers AS cc
  ON cc.month_start = sc.month_start
 AND cc.user_id = sc.user_id
GROUP BY sc.month_start
ORDER BY sc.month_start;
