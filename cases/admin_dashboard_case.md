# Case: PayFlow Subscription Operations Dashboard

## Business context

PayFlow product and support teams need a small internal dashboard for users, payments, subscriptions, failed payments, refunds, and churn. Without it, customer investigation depends on ad hoc data requests, metric definitions drift, and direct data access creates operational risk.

## Business goals

- Give teams a trusted view of product and payment health.
- Reduce support investigation time.
- Standardize metric definitions and data freshness.
- Replace broad direct data access with role-appropriate workflows and auditability.

## Users and stakeholders

Support agents, payment operations, product managers, product analysts, finance viewers, administrators; Engineering, Data, Security, and Compliance/Legal stakeholders as applicable.

## Scope

KPI summary, subscription/payment trends, trial funnel, retention, failed payments, refunds, exact-reference search, user lifecycle timeline, support case links, filters, limited exports, freshness/definition metadata, RBAC, and audit logs.

## Out of scope

General-purpose BI replacement, accounting ledger, raw payment instrument data, unrestricted query builder, provider configuration, and automatic financial-status overrides.

## Key requirements

- KPIs use canonical MRR, ARPU, churn, conversion, retention, failure, and refund definitions.
- Every chart exposes period, filters, timezone, freshness, and definition/version.
- Authorized support can search by safe exact identifiers and view masked linked history.
- Aggregates drill to permitted records while preserving filter context.
- Operational payment data refreshes within 5 minutes; product KPIs refresh daily by 06:00 UTC.
- Role permissions separate aggregate view, personal data, export, refund, approval, and administration.
- Privileged views/actions record actor, target, reason/action, timestamp, and correlation ID.
- Stale/partial data is visibly labeled; alerts link to an owner and runbook.

## Decision notes

- The MVP dashboard is operational first: it helps support and product teams understand customer state, payment outcomes, and failed renewals. It is not an accounting ledger or full BI replacement.
- Manual subscription extensions are allowed only for authorized roles, require a reason, and write an audit log entry. This keeps support flexible without making hidden entitlement changes normal.
- Payment data is masked by default. Provider references are visible only where they help support or reconciliation.
- Dashboard metrics show freshness and definitions because delayed webhooks and refund corrections can change recent numbers.

## Key metrics

Dashboard adoption, query/page latency, data freshness SLA, metric reconciliation variance, failed refreshes, support handling time, self-service resolution, export volume, unauthorized/denied access, and alert acknowledgment time.

## Risks

Conflicting definitions, late data, hidden currency/timezone differences, privacy exposure, overbroad permissions, misleading small cohorts, expensive queries, unaudited exports, and dashboards treated as accounting truth.

## Expected result

A fast, understandable dashboard that supports decisions and customer investigation with explicit definitions and freshness. Access is least-privileged and auditable, aggregate metrics reconcile to canonical sources, and operational exceptions lead to clear next actions.
