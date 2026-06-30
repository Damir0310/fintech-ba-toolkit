/*
Business purpose:
  Calculate month-end Monthly Recurring Revenue (MRR) by currency.

Assumed columns:
  subscriptions(id, user_id, started_at, ended_at, monthly_price_minor,
                currency, is_test)

Definition and assumptions:
  - A subscription contributes its normalized monthly price when it has started
    before the next month boundary and has not ended before that boundary.
  - Prices are already normalized to a monthly amount and exclude one-time fees.
  - Currency totals remain separate; conversion belongs in an approved FX model.
  - $1 and $2 are inclusive start/end month dates supplied by the client.
*/
WITH months AS (
    SELECT generate_series(
        date_trunc('month', CAST($1 AS date)),
        date_trunc('month', CAST($2 AS date)),
        interval '1 month'
    ) AS month_start
)
SELECT
    m.month_start::date AS month,
    s.currency,
    SUM(s.monthly_price_minor) AS mrr_minor,
    COUNT(DISTINCT s.id) AS active_subscriptions,
    COUNT(DISTINCT s.user_id) AS paying_users
FROM months AS m
JOIN subscriptions AS s
  ON s.started_at < m.month_start + interval '1 month'
 AND (s.ended_at IS NULL OR s.ended_at > m.month_start + interval '1 month')
 AND COALESCE(s.is_test, false) = false
GROUP BY m.month_start, s.currency
ORDER BY m.month_start, s.currency;
