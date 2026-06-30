# Case: External Payment Provider Integration

## Business context

A fintech product team is adding an external provider for subscription payments. The provider processes payment methods and sends asynchronous status events; the product must keep subscription access and operational records consistent.

## Business goals

- Enable secure, reliable payment collection.
- Prevent duplicate charges and false access activation.
- Handle asynchronous success, failure, action, and refund outcomes.
- Make financial mismatches detectable and operationally resolvable.

## Users and stakeholders

Customers, support/payment operations, Product, Engineering, QA, Security, Finance, Analytics, and the provider's technical/operations teams.

## Scope

Payment creation/status, hosted customer interaction, status mapping, signed webhooks, idempotency, timeout/retry behavior, full/partial refunds, reconciliation, monitoring, and support evidence.

## Out of scope

Direct storage of payment instrument data, provider selection/procurement, merchant settlement accounting, marketplace payouts, and chargeback representation.

## Key requirements

- Client sends plan/reference, while backend resolves authoritative amount/currency.
- Every payment/refund write has an idempotency key bound to account and canonical request.
- Ambiguous provider timeouts are reconciled before retry/new attempt.
- Webhooks verify raw-body signature, timestamp, event uniqueness, schema, reference, amount, and currency.
- Only valid state transitions apply; old events cannot regress success.
- Payment and subscription outcome update atomically; notification retries independently.
- Refund total cannot exceed captured refundable balance and all decisions/actions are audited.
- Daily reconciliation compares provider/internal reference, status, amount, currency, and refunds.

## Key metrics

Payment success/failure by method and category, p95 provider latency, webhook p99 lag, duplicate rate, recovery rate, long-pending count, reconciliation mismatch count/value, refund rate, and time to resolution.

## Risks

Provider outage, duplicate/out-of-order events, forged/replayed webhook, credential exposure, amount mismatch, unsafe retries, unknown statuses, refund overage, and weak incident ownership.

## Expected result

A versioned integration contract, verified event pipeline, safe retry/idempotency model, mapped statuses, tested failure scenarios, reconciliation queue, operational dashboard, alerts, and runbooks. Provider uncertainty cannot silently create financial or entitlement inconsistency.
