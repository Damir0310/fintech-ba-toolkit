/*
Business purpose:
  Calculate trial-to-paid conversion by trial-start month.

Assumed columns:
  subscriptions(id, user_id, trial_start, trial_end, is_test)
  payments(id, user_id, status, succeeded_at, amount_minor, is_test)

Definition:
  A trial user converts when their first successful positive-value payment occurs
  between trial start and 30 days after trial end. Use only matured cohorts whose
  entire conversion window has elapsed at $1 (the as-of timestamp).
*/
WITH trial_users AS (
    SELECT DISTINCT ON (s.user_id)
        s.user_id,
        s.trial_start,
        s.trial_end
    FROM subscriptions AS s
    WHERE s.trial_start IS NOT NULL
      AND s.trial_end IS NOT NULL
      AND COALESCE(s.is_test, false) = false
    ORDER BY s.user_id, s.trial_start, s.id
),
first_success AS (
    SELECT
        p.user_id,
        MIN(p.succeeded_at) AS first_paid_at
    FROM payments AS p
    WHERE p.status = 'succeeded'
      AND p.amount_minor > 0
      AND COALESCE(p.is_test, false) = false
    GROUP BY p.user_id
),
matured AS (
    SELECT
        t.user_id,
        t.trial_start,
        t.trial_end,
        f.first_paid_at
    FROM trial_users AS t
    LEFT JOIN first_success AS f ON f.user_id = t.user_id
    WHERE t.trial_end + interval '30 days' <= CAST($1 AS timestamptz)
)
SELECT
    date_trunc('month', trial_start)::date AS cohort_month,
    COUNT(*) AS trial_users,
    COUNT(*) FILTER (
        WHERE first_paid_at >= trial_start
          AND first_paid_at <= trial_end + interval '30 days'
    ) AS converted_users,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE first_paid_at >= trial_start
              AND first_paid_at <= trial_end + interval '30 days'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS conversion_rate_pct
FROM matured
GROUP BY date_trunc('month', trial_start)
ORDER BY cohort_month;
