# Subscription Product Metrics

## Measurement principles

- Define population, event/state, time window, timezone, currency treatment, exclusions, and late-data policy.
- Use a canonical semantic model so dashboard and SQL definitions match.
- Segment carefully; small cohorts and changing plan mix can mislead.
- Version material definition changes and annotate releases/incidents.
- Treat examples below as starting contracts, not universal accounting rules.

## Monthly Recurring Revenue (MRR)

**Definition:** Normalized monthly recurring subscription value active at a month-end snapshot.

**Formula:** `sum(monthly normalized recurring price for active paid subscriptions)`

**Business meaning:** Indicates the current recurring revenue run rate, not cash collected or recognized accounting revenue.

**Example interpretation:** MRR grew from €100k to €108k (+8%), but €12k expansion and €4k new MRR were partly offset by €8k churned MRR. Exclude one-time fees, refunds, and taxes unless the approved definition says otherwise.

## Average Revenue per User (ARPU)

**Definition:** Recurring revenue per average active paying user in a period.

**Formula:** `period recurring revenue / average active paying users` (or `MRR / month-end paying users` for a clearly labeled snapshot variant)

**Business meaning:** Shows revenue density and can reflect pricing, plan mix, discounts, or account structure.

**Example interpretation:** ARPU rising from €20 to €23 alongside flat customer count suggests a shift toward higher-value plans; it does not by itself prove price acceptance.

## Customer Lifetime Value (LTV)

**Definition:** Estimated gross profit contributed by a customer over the relationship.

**Simple formula:** `ARPU × gross margin % / monthly customer churn rate`

**Business meaning:** Helps evaluate sustainable acquisition/support investment. The simple formula assumes stable churn and revenue; cohort or survival models are preferable when those assumptions fail.

**Example interpretation:** €25 ARPU × 80% margin / 4% monthly churn = estimated €500 LTV. Report assumptions and uncertainty; do not compare this directly with revenue-only LTV.

## Customer Churn Rate

**Definition:** Share of customers active at period start whose final paid subscription ended during the period.

**Formula:** `churned starting customers / active customers at period start × 100%`

**Business meaning:** Measures customer loss from the existing base. Separate voluntary and involuntary churn when possible.

**Example interpretation:** 40 of 1,000 starting customers churned in July: 4.0% monthly churn. New July customers are not in this denominator.

## Trial-to-Paid Conversion

**Definition:** Share of eligible trial starters who obtain a first successful paid subscription within the conversion window.

**Formula:** `converted trial users / trial-start cohort users × 100%`

**Business meaning:** Shows how effectively trial experience and purchase flow produce paid adoption.

**Example interpretation:** 250 of 1,000 June trial starters paid by 30 days after trial end: 25%. Use only fully matured cohorts for a final rate.

## Retention

**Definition:** Share of a start cohort that still meets the chosen active condition in a later period.

**Formula:** `retained cohort users at period N / cohort users × 100%`

**Business meaning:** Shows durability of customer or product value. State whether retention is subscription-, revenue-, or activity-based.

**Example interpretation:** 600 of 1,000 January paid starters have paid entitlement in month 3: month-3 paid retention is 60%.

## Failed Payment Rate

**Definition:** Share of terminal payment attempts that failed during a period.

**Formula:** `failed attempts / (failed + succeeded attempts) × 100%`

**Business meaning:** Indicates payment friction/provider performance. A customer-level variant answers a different question; exclude pending/action-required until terminal.

**Example interpretation:** 700 failed and 9,300 succeeded attempts: 7.0%. A spike isolated to one method/provider suggests an operational issue rather than broad customer affordability.

## Refund Rate

**Definition:** Refunded value as a share of successfully captured value for an agreed attribution window.

**Formula:** `successful refunded amount / captured payment amount × 100%`

**Business meaning:** Indicates revenue reversal and potential service, policy, or product-quality issues.

**Example interpretation:** €5k refunded against €200k captured in July gives 2.5% on a transaction-date basis. A cohort-based rate may be better when refunds arrive much later.

## Required dimensions and guardrails

Useful dimensions include plan, billing period, acquisition channel, market, currency, provider/method, customer tenure, and failure category. Apply privacy thresholds, role-based access, and currency conversion rules. Always expose freshness and definition links.

## Metric ownership template

| Metric | Business owner | Data owner | Canonical source | Refresh | Quality check |
|---|---|---|---|---|---|
| MRR | Product/Finance | Analytics | Subscription periods/prices | Daily | Reconcile to plan totals |
| Failed payment rate | Payments | Analytics | Terminal payment attempts | Hourly | Provider status comparison |
| Trial conversion | Growth/Product | Analytics | Trial cohort + first success | Daily | Mature-cohort completeness |
