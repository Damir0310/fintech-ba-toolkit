# Acceptance Criteria Examples

These examples show how to make criteria specific, observable, and testable.

## Replace vague statements

| Weak | Stronger Given / When / Then |
|---|---|
| Payment should be fast. | **Given** normal peak load and a responsive provider stub, **when** payment creation is requested, **then** the API returns next-action details within 2 seconds at p95. |
| Prevent duplicate payments. | **Given** an accepted request with idempotency key `K`, **when** an equivalent request repeats with `K`, **then** the original result is returned and one provider payment exists. |
| Admin can see status. | **Given** an admin with `subscription:read`, **when** they open a record, **then** current state, effective dates, and linked attempts appear and the access is audited. |
| Handle webhook errors. | **Given** an invalid signature, **when** a webhook is received, **then** return 401, persist no business state change, increment the rejection metric, and log no raw secret. |

## Payment boundaries

### Amount mismatch

- **Given** internal payment `P1` expects 2,000 minor units in EUR
- **When** a signed success event for `P1` reports 1,900 EUR
- **Then** the event is retained as a mismatch for investigation
- **And** `P1` and its subscription are not marked successful
- **And** a high-severity reconciliation alert is emitted

### Different payload under one key

- **Given** idempotency key `K` was used for plan A at 2,000 EUR
- **When** `K` is reused for plan B at 3,000 EUR
- **Then** the request is rejected with `IDEMPOTENCY_CONFLICT`
- **And** the original payment remains unchanged

## Time boundaries

### Trial expiration

- **Given** a trial interval `[2026-07-01T12:00:00Z, 2026-07-15T12:00:00Z)`
- **When** access is checked at `2026-07-15T11:59:59Z`
- **Then** trial access is available
- **When** access is checked at `2026-07-15T12:00:00Z`
- **Then** trial access is unavailable unless another entitlement applies

### Cancellation at period end

- **Given** an active subscription paid through August 1 and marked to cancel
- **When** cancellation is requested on July 20
- **Then** renewal is disabled and access remains through the exclusive period end

## Asynchronous behavior

### Duplicate webhook

- **Given** provider event `evt_123` was processed successfully
- **When** the exact event is delivered again
- **Then** the endpoint returns a successful acknowledgment
- **And** no second state transition, notification, or analytics event occurs

### Out-of-order webhook

- **Given** payment `P1` is already `succeeded`
- **When** an older `payment.pending` event arrives
- **Then** `P1` remains `succeeded`
- **And** the event and ignored-transition reason remain auditable

## Error response contract

- **Given** a required `currency` field is missing
- **When** payment creation is submitted
- **Then** the API returns HTTP 422 with code `VALIDATION_ERROR`
- **And** details identify `currency` without echoing sensitive fields
- **And** the response includes a correlation ID

## Review prompts

- Can QA establish the Given state without guessing?
- Is the triggering event singular and clear?
- Are results observable through API, UI, state, event, or audit evidence?
- Are money, currency, timezone, permissions, and timing explicit?
- Is retry/duplicate behavior covered for external calls?
- Does each rule have one authoritative source?
