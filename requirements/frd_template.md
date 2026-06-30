# Functional Requirements Document Template

This template translates approved business requirements into observable system behavior.

## 1. Purpose and traceability

**Feature:** Trial-to-paid subscription  
**Parent requirements:** BR-01 through BR-05 in the [BRD](brd_template.md)  
**Related artifacts:** user stories, process flows, API contract, metric definitions

## 2. Actors and systems

- Customer: registers, starts a trial, pays, cancels, or requests a refund.
- Administrator: investigates accounts and performs permitted support actions.
- Product backend: owns subscription state and access decisions.
- Payment provider: authorizes/captures payments and emits status events.
- Notification service: sends lifecycle communications.

## 3. Preconditions

- The account is verified and not blocked.
- The requested plan is active and available in the customer's market/currency.
- Trial or purchase eligibility has been evaluated.
- Provider credentials and webhook verification are configured.

## 4. Functional requirements

Use one verifiable behavior per requirement.

| ID | Behavior | Inputs | Output/state | Error behavior | Source |
|---|---|---|---|---|---|
| FR-01 | Register an account with unique normalized email | Email, password, consent | User in `pending_verification` | `EMAIL_IN_USE`, validation errors | BR-01 |
| FR-02 | Activate a trial for an eligible verified user | User, plan | Subscription in `trialing`; start/end timestamps | `TRIAL_NOT_ELIGIBLE` | BR-01 |
| FR-03 | Create one provider payment for an idempotent purchase request | User, plan, idempotency key | Internal payment in `pending`; provider redirect/token | Reuse original result for duplicate key | BR-02, BR-03 |
| FR-04 | Process verified provider success events exactly once | Signed webhook | Payment `succeeded`; subscription `active` | Reject invalid signature; acknowledge duplicate | BR-02, BR-03 |
| FR-05 | Record a failed attempt without activating access | Failure event/code | Payment `failed`; subscription remains non-active or becomes `past_due` | Map unknown provider code to generic category | BR-02 |
| FR-06 | Cancel renewal at period end | Subscription, actor | `cancel_at_period_end=true`; audit event | Reject terminal subscriptions | BR-04 |
| FR-07 | Create a valid full or partial refund | Payment, amount, reason | Refund `pending`; provider request | Reject excess or duplicate refund | BR-05 |
| FR-08 | Search administrative records by safe identifiers | User/payment/provider reference | Paginated linked summary | Mask sensitive fields; log access | BR-04 |

## 5. State model

### Subscription states

`trialing`, `active`, `past_due`, `canceled`, `expired`

Allowed transitions must be explicit. For example, `trialing -> active` requires successful payment; `past_due -> active` requires recovered payment; terminal `expired` cannot return to `active` without a new subscription.

### Payment states

`created`, `pending`, `requires_action`, `succeeded`, `failed`, `canceled`, `partially_refunded`, `refunded`

## 6. Main scenario: first paid subscription

1. Customer selects an available plan.
2. Backend validates account and plan, then creates an internal payment.
3. Backend creates a provider payment using the same business idempotency key.
4. Customer completes provider interaction.
5. Backend verifies and stores the webhook event.
6. On success, backend updates payment and subscription atomically.
7. Notification is queued after commit.
8. API returns current status; dashboard metrics receive a lifecycle event.

## 7. Alternate and exception scenarios

- Customer abandons provider page: payment stays `pending` until timeout reconciliation marks it `canceled` or `failed`.
- Strong authentication is needed: expose `requires_action`; do not activate access.
- Webhook arrives before redirect: webhook remains authoritative; redirect reads current state.
- Events arrive out of order: only valid state transitions apply; all events remain auditable.
- Provider times out after request: retry only with the same idempotency key and reconcile before a new attempt.

## 8. Data requirements

| Entity | Required fields | Retention/quality rule |
|---|---|---|
| Subscription | ID, user, plan, status, period dates, trial dates, cancellation fields | One current status; UTC timestamps |
| Payment | ID, provider reference, amount minor units, currency, status, error category | Immutable financial amount; unique provider reference |
| Webhook event | Provider event ID, type, received/processed timestamps, payload hash, outcome | Provider event ID unique; restricted payload access |
| Audit event | Actor, action, target, before/after summary, timestamp, correlation ID | Append-only and searchable |

## 9. Interfaces and validation

- API payloads use JSON, ISO 8601 UTC timestamps, and ISO 4217 currency codes.
- Monetary amounts use integer minor units.
- Client validation improves usability; server validation is authoritative.
- Error responses include stable machine code, safe message, correlation ID, and field details where relevant.

## 10. Acceptance and observability

- Link every FR to at least one acceptance scenario and test.
- Log correlation IDs across product backend and provider calls.
- Publish counters for requests, successes, failures, duplicates, webhook lag, and reconciliation mismatches.
- Record product events only after the corresponding transaction commits.

## 11. Open questions and approvals

Track unresolved behavior with an owner and decision date. Approval should include Product, Engineering, QA, Operations, Security, and Analytics for the sections they own.
