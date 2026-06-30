# Admin and Product Analytics Dashboard Requirements

## Purpose

Provide trusted, role-appropriate visibility into users, subscriptions, payment health, revenue movement, and support workload. The dashboard supports monitoring and investigation; it is not an accounting ledger.

## Users and decisions

| Role | Decisions supported |
|---|---|
| Product manager | Funnel/retention changes, roadmap priorities |
| Product analyst | Metric diagnosis, cohort and segment analysis |
| Payments operations | Failure spikes, recovery, reconciliation issues |
| Support agent | Customer lifecycle/status investigation |
| Finance viewer | Recurring value and refund/reconciliation trends |
| Administrator | Access/role management and audit review |

## Summary page

### KPI cards

MRR, active paid users, ARPU, customer churn, trial-to-paid conversion, failed payment rate, recovery rate, refund rate/value. Each card shows value, comparison period, absolute/percentage change, data freshness, and definition link.

### Visuals

- MRR movement: opening, new, expansion, contraction, churn, closing.
- Trial funnel: started, completed/expired, payment attempted, converted.
- Subscription trend by state and plan.
- Payment attempts/success/failure over time by method/provider.
- Retention heatmap by first-paid cohort.
- Refund value and count by reason/plan.

## Operational pages

### Payments

Filterable attempts with internal/provider references, amount/currency, normalized/provider status, failure category, timestamps, subscription, retry count, webhook lag, and reconciliation status. Sensitive details are masked.

### Subscriptions

Current state, plan, trial/current period, cancellation/grace fields, linked attempts/refunds, and chronological state history. Search supports exact user, subscription, internal payment, and provider reference.

### Support cases

Case reference, category, status, owner, age, linked entities, last action, and SLA flag. Permitted actions require confirmation, reason, policy result, and audit record.

## Global filters

Date range, timezone, plan, billing period, market, currency/display currency, provider, payment method, acquisition channel, subscription state, and new/existing customer. Filters state whether they apply by event date, cohort date, or snapshot date.

## Data and metric requirements

- Canonical definitions follow [product metrics](product_metrics.md).
- Financial source values retain original currency; converted views show rate/source/date.
- Product KPI data refreshes daily by 06:00 UTC; operational payment status refreshes within 5 minutes.
- Late events reprocess affected periods; finalized historical changes are annotated.
- Dashboard exposes `last successful refresh`, known incident banner, and metric version.
- Totals reconcile to canonical datasets within documented tolerance.

## Functional requirements

| ID | Requirement | Acceptance note |
|---|---|---|
| DASH-01 | Users can save/share filter state without embedding secrets. | URL or saved view reproduces filters for authorized user |
| DASH-02 | Every KPI opens its definition and lineage summary. | Definition, owner, refresh, exclusions visible |
| DASH-03 | Authorized users can drill from aggregate to permitted records. | Totals/filter context remain consistent |
| DASH-04 | Exports preserve filters, timezone, generated time, and definition version. | CSV metadata accompanies data |
| DASH-05 | Operational thresholds create owned alerts without duplicating each refresh. | Alert has rule, severity, runbook, acknowledgment |
| DASH-06 | Privileged record views/actions are audited. | Actor, target, reason, timestamp, correlation ID recorded |

## Access and privacy

- Role-based permissions separate analytics aggregates, customer data, refunds, exports, and configuration.
- Use least privilege, MFA, session timeout, field masking, export limits, and audit logs.
- Hide or aggregate small cohorts according to privacy policy.
- Do not expose raw provider payloads, credentials, or payment instrument details.

## Performance and reliability

- Summary page: p95 load under 3 seconds for common 12-month view.
- Record search: p95 under 2 seconds for exact supported identifiers.
- Paginate detail lists and cap synchronous exports; queue larger jobs.
- If data is stale or partial, show a warning rather than silently displaying it as current.

## Alerts

Examples: failed payment rate > 1.5x trailing four-week baseline for 15 minutes; webhook p99 lag > 5 minutes; reconciliation mismatch value above approved threshold; daily metric refresh failed. Thresholds require backtesting and an assigned runbook/owner.

## Validation and release

Reconcile samples to source records, test boundary dates/timezones, compare dashboard/SQL results, validate role matrix, exercise stale/partial states, and obtain Product, Analytics, Operations, Security, and Finance approval for their owned areas.
