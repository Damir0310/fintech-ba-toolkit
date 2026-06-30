# Non-Functional Requirements

Quality requirements should be measurable, owned, and tested. The thresholds below are examples for a modest subscription product; adjust them using traffic, risk, and cost evidence.

## Availability and resilience

| ID | Requirement | Verification |
|---|---|---|
| NFR-AV-01 | Customer subscription APIs achieve 99.9% monthly availability, excluding approved maintenance. | Service-level dashboard |
| NFR-AV-02 | A provider timeout must not cause a duplicate charge; retries reuse the original idempotency key. | Fault-injection test |
| NFR-AV-03 | Unprocessed webhook events are recoverable for at least 7 days. | Replay exercise |
| NFR-AV-04 | Recovery point objective is 15 minutes and recovery time objective is 2 hours for subscription/payment records. | Restore test twice yearly |

## Performance and capacity

| ID | Requirement | Verification |
|---|---|---|
| NFR-P-01 | Read endpoints respond within 500 ms at p95 under expected peak load. | Load test and production telemetry |
| NFR-P-02 | Payment creation responds within 2 seconds at p95, excluding customer interaction. | Provider-stub load test |
| NFR-P-03 | Verified webhooks are acknowledged within 2 seconds at p95 and processed within 60 seconds at p99. | Webhook lag dashboard |
| NFR-P-04 | Capacity supports 3x forecast peak volume without breaching latency targets. | Capacity test |

## Security and privacy

- Enforce TLS 1.2+ in transit and approved encryption at rest.
- Do not log credentials, full payment instrument data, authentication secrets, or raw sensitive payloads.
- Verify webhook signature and timestamp before accepting an event; reject replayed or stale requests.
- Apply least privilege and MFA to administrative access; separate view, refund, and configuration roles.
- Keep append-only audit records for privileged reads and mutations.
- Define data classification, retention, deletion, and incident-response ownership with security/legal stakeholders.

## Data integrity and consistency

- Store monetary amounts as integers in minor units plus currency.
- Enforce unique provider payment and webhook event identifiers.
- Apply payment and subscription state changes atomically where possible.
- Use UTC for persisted timestamps and retain original provider timestamps.
- Reconcile internal successful payments against provider reports daily; alert on mismatches.
- Document eventual-consistency windows for dashboards and notifications.

## Usability and accessibility

- Payment status language must distinguish pending, action required, failed, and complete.
- Errors must state a safe next action without exposing provider internals.
- Customer and admin interfaces target WCAG 2.2 AA for relevant journeys.
- Dates, numbers, and currency are localized for display while canonical values remain unchanged.

## Maintainability and operability

- APIs are versioned and backward-incompatible changes require a migration plan.
- Every request and asynchronous event carries a correlation ID.
- Alerts link to a runbook and define severity, owner, and escalation path.
- Configuration changes are reviewed, auditable, and reversible.
- State transitions and provider-code mappings have automated tests.

## Compliance and auditability

Compliance scope depends on product, market, data, and provider model. Record the applicable obligations and evidence owner instead of assuming a universal checklist. At minimum, retain requirement decisions, access changes, refund actions, and reconciliation outcomes according to the approved retention schedule.

## Review record

| Area | Reviewer | Evidence | Result | Date |
|---|---|---|---|---|
| Security | Security owner | Threat model / test report | Pending | YYYY-MM-DD |
| Reliability | Engineering owner | Load and recovery tests | Pending | YYYY-MM-DD |
| Accessibility | Product/UX owner | Accessibility review | Pending | YYYY-MM-DD |
