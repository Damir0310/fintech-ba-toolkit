# Webhook Requirements

These requirements use **PayFlow Subscription App** and the fictional `DemoPay` provider as the working context. The goal is to keep payment, subscription, refund, support, and analytics state aligned when provider events arrive asynchronously.

## Endpoint

```http
POST /v1/webhooks/payment-provider
Content-Type: application/json
Provider-Signature: t=1782900000,v1=<signature>
Provider-Event-Id: evt_01JY6PBQ4S
```

Use a dedicated unauthenticated-by-user endpoint protected by provider signature validation, transport security, replay controls, and rate/size limits.

## Supported event types

| Event | Required behavior |
|---|---|
| `payment.pending` | Record progress without granting access |
| `payment.requires_action` | Expose safe continuation state |
| `payment.succeeded` | Validate financial fields; update payment/subscription once |
| `payment.failed` | Record normalized failure and invoke recovery policy |
| `payment.canceled` | Stop that attempt without affecting prior success |
| `refund.succeeded` | Update aggregate refunded amount and audit record |
| `refund.failed` | Preserve failure reason category and operational next action |

Unknown events should be recorded with an unsupported outcome and acknowledged if authentic, so provider retries do not create noise. Monitor their volume and add explicit support before using them.

## Decision notes

- PayFlow activates paid access only after a verified successful provider event or trusted reconciliation result.
- Duplicate webhooks return a safe success response but do not repeat activation, refund application, notifications, or analytics events.
- Delayed webhooks must leave enough evidence for support: provider reference, received timestamp, processing outcome, and linked user/subscription.
- Refund webhooks update net revenue inputs; fully refunded payments stay in history but are excluded from net revenue metrics.
- Manual replay or correction requires an audit trail with actor, reason, timestamp, and correlation ID.

## Validation order

1. Enforce HTTPS, POST, media type, and payload size.
2. Read raw request bytes.
3. Parse signature header and reject timestamps outside the approved tolerance.
4. Calculate signature using the active/previous secret and constant-time comparison.
5. Check provider event ID and replay indicators.
6. Parse schema and supported version.
7. Match internal/provider references, amount, and currency.
8. Validate the state transition.
9. Persist event and business changes transactionally.
10. Return acknowledgment.

## Delivery, retries, and acknowledgment

- Return `2xx` only when the event is durably stored or already durably processed.
- Return `400` for malformed payload, `401` for invalid signature, and `413` for excess size.
- Return `5xx` for temporary internal inability to store/process so the provider may retry.
- Do not rely on a fixed delivery order or exactly-once delivery.
- Keep synchronous work short. If processing is asynchronous, atomically enqueue/store before `2xx`.
- Internal workers use exponential backoff with jitter, a maximum attempt count, and a dead-letter operational queue.

## Idempotency and ordering

Enforce unique `(provider, provider_event_id)`. Duplicate authentic events return `200` without repeating state changes, notifications, entitlement, or analytics. Use provider occurrence timestamp/version plus allowed transition rules; an older pending event cannot regress a succeeded payment.

## Example event

```json
{
  "id": "evt_01JY6PBQ4S",
  "type": "payment.succeeded",
  "occurred_at": "2026-07-01T12:15:30Z",
  "data": {
    "payment_reference": "provider_pay_8421",
    "merchant_reference": "pay_01JY6N3R7F9Z2",
    "amount": 2000,
    "currency": "EUR",
    "status": "captured"
  }
}
```

## Audit and observability

Record event ID/type, received and occurred timestamps, payload hash or restricted payload reference, verification result, processing outcome, linked entity, attempt count, and correlation ID. Measure delivery lag, processing lag, duplicates, invalid signatures, failures, dead letters, and unknown event types.

## Security and privacy

Rotate secrets with overlap, prevent raw payloads from normal application logs, restrict replay tools, and audit every manual replay. Test valid/invalid signatures, modified bodies, stale timestamps, duplicate events, out-of-order events, and secret rotation.
