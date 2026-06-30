/*
Business purpose:
  Monitor terminal payment failure rate and affected users by calendar day,
  currency, and normalized failure category.

Assumed columns:
  payments(id, user_id, status, amount_minor, currency, failure_code,
           created_at, completed_at, is_test)

Definition:
  Denominator contains only terminal succeeded/failed attempts completed in the
  reporting window. Pending and requires_action attempts are excluded.
*/
WITH terminal_attempts AS (
    SELECT
        p.id,
        p.user_id,
        p.status,
        p.amount_minor,
        p.currency,
        p.failure_code,
        p.completed_at
    FROM payments AS p
    WHERE p.status IN ('succeeded', 'failed')
      AND p.completed_at >= CAST($1 AS timestamptz)
      AND p.completed_at < CAST($2 AS timestamptz)
      AND COALESCE(p.is_test, false) = false
),
daily_totals AS (
    SELECT
        completed_at::date AS payment_date,
        currency,
        COUNT(*) AS terminal_attempts,
        COUNT(*) FILTER (WHERE status = 'failed') AS failed_attempts,
        COUNT(DISTINCT user_id) FILTER (WHERE status = 'failed') AS affected_users,
        SUM(amount_minor) FILTER (WHERE status = 'failed') AS failed_amount_minor
    FROM terminal_attempts
    GROUP BY completed_at::date, currency
)
SELECT
    payment_date,
    currency,
    terminal_attempts,
    failed_attempts,
    affected_users,
    COALESCE(failed_amount_minor, 0) AS failed_amount_minor,
    ROUND(
        100.0 * failed_attempts / NULLIF(terminal_attempts, 0),
        2
    ) AS failed_payment_rate_pct
FROM daily_totals
ORDER BY payment_date, currency;

-- Failure-category breakdown for operational diagnosis.
WITH terminal_attempts AS (
    SELECT
        p.user_id,
        p.amount_minor,
        p.failure_code
    FROM payments AS p
    WHERE p.status = 'failed'
      AND p.completed_at >= CAST($1 AS timestamptz)
      AND p.completed_at < CAST($2 AS timestamptz)
      AND COALESCE(p.is_test, false) = false
)
SELECT
    COALESCE(failure_code, 'unknown') AS failure_category,
    COUNT(*) AS failed_attempts,
    COUNT(DISTINCT user_id) AS affected_users,
    SUM(amount_minor) AS failed_amount_minor
FROM terminal_attempts
GROUP BY COALESCE(failure_code, 'unknown')
ORDER BY failed_attempts DESC;
