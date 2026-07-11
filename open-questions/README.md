# Open Questions

Open questions help Business Analysts clarify unclear product, business, and technical decisions before implementation. They are useful when a feature sounds clear at a high level but still has unresolved rules, edge cases, ownership, data needs, or operational consequences.

For PayFlow Subscription App, open questions are especially important because small ambiguities can affect payment access, subscription state, refund handling, admin permissions, analytics, customer communication, and reconciliation.

## How to Use This Section

Use these questions during discovery sessions, requirements review, backlog refinement, integration planning, dashboard definition, and release readiness checks.

For each question, capture:

- Decision or answer
- Owner
- Source of truth
- Related requirement, rule, or story
- Follow-up action
- Target resolution date

## Files in This Section

| File | Purpose |
|---|---|
| [Payment integration questions](payment_integration_questions.md) | Questions about statuses, webhooks, duplicate events, timeouts, failures, refunds, idempotency, reconciliation, and notifications |
| [Subscription logic questions](subscription_logic_questions.md) | Questions about trials, grace periods, renewals, cancellations, plan changes, expiration, and manual extensions |
| [Admin dashboard questions](admin_dashboard_questions.md) | Questions about roles, filters, audit logs, manual actions, sensitive data, and support workflow |
| [Analytics questions](analytics_questions.md) | Questions about metrics, revenue logic, refunds, failed payments, churn, conversion, refresh frequency, and segmentation |

## Review Guidance

Strong open questions should be:

- Specific enough to produce a decision.
- Connected to a real product behavior or reporting need.
- Written in plain language.
- Assigned to the right stakeholder or team.
- Resolved before implementation when the answer affects scope, logic, testing, or data.

Open questions are not a substitute for requirements. They are a working tool for finding gaps before those gaps become defects, support issues, or unreliable dashboards.
