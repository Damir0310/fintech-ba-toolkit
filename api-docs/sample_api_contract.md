# Sample Subscription API Contract

Base URL: `https://api.example.test/v1`  
Media type: `application/json`  
Authentication: Bearer token for customer/admin endpoints  
Time: ISO 8601 UTC  
Money: integer minor units plus ISO 4217 currency

## Create a subscription payment

`POST /payments`

Headers:

```http
Authorization: Bearer <token>
Idempotency-Key: 7a9dce3a-5678-4df6-a23d-550cb4a70c2e
```

Request:

```json
{
  "plan_id": "plan_monthly_standard",
  "return_url": "https://app.example.test/billing/result"
}
```

Response `201 Created`:

```json
{
  "id": "pay_01JY6N3R7F9Z2",
  "status": "pending",
  "amount": 2000,
  "currency": "EUR",
  "subscription_id": "sub_01JY6N2JB8",
  "next_action": {
    "type": "redirect",
    "url": "https://checkout.provider.test/session/example"
  },
  "created_at": "2026-07-01T12:00:00Z"
}
```

The server derives amount/currency from the active plan. Repeating the equivalent request with the same key returns the original result; a changed payload returns `409 IDEMPOTENCY_CONFLICT`.

## Get payment status

`GET /payments/{payment_id}`

Response `200 OK`:

```json
{
  "id": "pay_01JY6N3R7F9Z2",
  "status": "succeeded",
  "amount": 2000,
  "currency": "EUR",
  "subscription_id": "sub_01JY6N2JB8",
  "failure": null,
  "updated_at": "2026-07-01T12:15:31Z"
}
```

Payment status enum: `created`, `pending`, `requires_action`, `succeeded`, `failed`, `canceled`, `partially_refunded`, `refunded`.

## Get subscription

`GET /subscriptions/{subscription_id}`

```json
{
  "id": "sub_01JY6N2JB8",
  "plan_id": "plan_monthly_standard",
  "status": "active",
  "current_period_start": "2026-07-01T12:15:31Z",
  "current_period_end": "2026-08-01T12:15:31Z",
  "cancel_at_period_end": false,
  "trial_end": null
}
```

Subscription status enum: `trialing`, `active`, `past_due`, `canceled`, `expired`.

## Cancel renewal

`POST /subscriptions/{subscription_id}/cancellation`

Request:

```json
{
  "effective": "period_end",
  "reason": "not_using_enough"
}
```

Response `200 OK` returns the subscription with `cancel_at_period_end: true`. Repeating the request is idempotent. Immediate termination is unsupported in this sample customer contract.

## Request refund

`POST /payments/{payment_id}/refund-requests`

```json
{
  "amount": 1000,
  "reason": "service_issue",
  "comment": "Optional customer context"
}
```

Response `202 Accepted`:

```json
{
  "id": "rr_01JY72A3M4",
  "payment_id": "pay_01JY6N3R7F9Z2",
  "amount": 1000,
  "currency": "EUR",
  "status": "requested",
  "created_at": "2026-07-02T09:10:00Z"
}
```

## Webhook contract

`POST /webhooks/payment-provider` is described in [webhook requirements](webhook_requirements.md). Relevant types are `payment.pending`, `payment.requires_action`, `payment.succeeded`, `payment.failed`, `payment.canceled`, `refund.succeeded`, and `refund.failed`.

## Error example

```json
{
  "error": {
    "code": "INVALID_STATE_TRANSITION",
    "message": "The requested action is not valid for the current subscription state.",
    "details": [],
    "retryable": false,
    "correlation_id": "req_01JY72B77N"
  }
}
```

See [API error handling](api_error_handling.md) for mappings and retry rules.

## Security and evolution

- Require object-level authorization on every customer/admin resource.
- Mask identifiers and fields according to actor role.
- Validate redirect URLs against an allow-list.
- Rate-limit creation, authentication, and refund routes.
- Additive optional fields are backward compatible; removals, meaning changes, and enum behavior changes require a versioned migration.
