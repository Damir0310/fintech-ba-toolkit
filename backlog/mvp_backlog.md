# MVP Backlog

## Product outcome

Deliver a reliable path from account registration and trial to paid subscription, with provider-confirmed state, essential customer communications, and enough operational visibility to support the service.

Priority uses Must / Should / Could for the first release. Estimates are relative story points, not elapsed time.

## Backlog

| ID | Feature / outcome | Priority | Points | Key acceptance summary | Dependencies |
|---|---|---:|---:|---|---|
| MVP-01 | Register and verify an account | Must | 5 | Unique normalized identity, expiring verification, consent evidence | Email service |
| MVP-02 | Activate one eligible 14-day trial | Must | 5 | Atomic eligibility; UTC interval; entitlement/event once | MVP-01, plan config |
| MVP-03 | Show available plan and current price | Must | 3 | Server-authoritative amount/currency; inactive plans blocked | Plan config |
| MVP-04 | Create an idempotent payment | Must | 8 | One internal/provider operation per key; safe next action | Provider sandbox |
| MVP-05 | Verify and process payment webhooks | Must | 8 | Signature/replay checks; deduplication; transition validation | MVP-04 |
| MVP-06 | Activate/renew access after confirmed success | Must | 5 | Atomic payment/subscription update; no redirect dependency | MVP-05 |
| MVP-07 | Handle failed/action-required payments | Must | 5 | Normalized categories; safe customer action; no false access | MVP-05 |
| MVP-08 | Cancel renewal and expire access | Must | 5 | Period-end behavior; idempotent expiration; notification | Scheduler |
| MVP-09 | Send lifecycle notifications | Must | 5 | Trial end, payment result, cancellation, expiration; retryable | Email service |
| MVP-10 | Admin record search and timeline | Must | 8 | User/subscription/payment lookup; masking; access audit | RBAC |
| MVP-11 | Basic payment health dashboard | Should | 5 | Attempts, success/failure, webhook lag, freshness | Analytics model |
| MVP-12 | Trial conversion and active subscriber metrics | Should | 5 | Approved definitions and cohort completeness | Event pipeline |
| MVP-13 | Full/partial refund workflow | Should | 8 | Balance/policy/permission validation; provider status; audit | Provider refunds |
| MVP-14 | Reconciliation queue | Must | 8 | Detect unknown/mismatched/long-pending payments; owner/status | Provider reporting |
| MVP-15 | Failed renewal recovery | Should | 8 | Policy-based retry/grace; cancel retries on success | Scheduler, MVP-07 |
| MVP-16 | Support case notes linked to lifecycle | Could | 3 | Append-only notes, author/time, safe content | MVP-10 |
| MVP-17 | CSV export for authorized operations | Could | 5 | Filters/metadata, size cap, audit | RBAC, dashboard |
| MVP-18 | Operational alerts and runbooks | Must | 5 | Owned thresholds for failures, lag, reconciliation | Monitoring |

## Cross-cutting acceptance

- Object-level authorization and least privilege are tested.
- Money uses minor units and currency; time uses UTC at rest.
- External writes are idempotent and ambiguous outcomes are reconciled.
- Sensitive values are neither stored nor logged outside approved scope.
- Correlation IDs connect API, provider, webhook, and audit records.
- Required product/operational events are emitted after committed state changes.
- Runbooks and dashboards exist for release-critical failure modes.

## Definition of ready

Problem/value, business rule source, acceptance criteria, data/API impacts, dependencies, analytics, security, UX states, test approach, and open-decision owners are known.

## Definition of done

Code and contract reviewed; automated and exploratory tests pass; telemetry, dashboards, alerts, runbook, migration/rollback, documentation, and stakeholder acceptance are complete for the item.

## Explicit MVP exclusions

Annual plans, proration, plan migration, multi-currency conversion, disputes/chargebacks, marketplace payouts, complex promotions, and accounting-ledger replacement.
