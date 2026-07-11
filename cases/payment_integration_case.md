# Case: PayFlow External Payment Provider Integration

## Business context

PayFlow Subscription App is adding a fictional external provider, `DemoPay`, for monthly subscription payments. DemoPay handles hosted checkout and sends asynchronous status events; PayFlow must keep subscription access, customer communication, and operational records consistent.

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

## Decision notes

- PayFlow activates paid access only after a verified successful webhook, not after a checkout redirect. This may create a short pending state, but it avoids granting access from an untrusted client-side signal.
- Duplicate webhook events are treated as normal provider behavior. They are acknowledged safely and must not duplicate subscription activation, revenue, refunds, or notifications.
- Delayed webhooks are visible to support through payment status, provider reference, and event timestamps so a pending customer record can be investigated without direct database access.
- Manual payment status changes are avoided in the MVP. Corrections should come from provider reconciliation or a controlled operational workflow.

## Key metrics

Payment success/failure by method and category, p95 provider latency, webhook p99 lag, duplicate rate, recovery rate, long-pending count, reconciliation mismatch count/value, refund rate, and time to resolution.

## Risks

Provider outage, duplicate/out-of-order events, forged/replayed webhook, credential exposure, amount mismatch, unsafe retries, unknown statuses, refund overage, and weak incident ownership.

## Expected result

A versioned integration contract, verified event pipeline, safe retry/idempotency model, mapped statuses, tested failure scenarios, reconciliation queue, operational dashboard, alerts, and runbooks. Provider uncertainty cannot silently create financial or entitlement inconsistency.
