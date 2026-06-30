# Payment Provider Integration

## Context and boundaries

The product backend owns plan pricing, payment intent, subscription entitlement, customer-facing state, and audit records. The provider owns payment-method handling and the authoritative processing result. Browser redirects are informational; signed server-to-server events drive financial state.

## Integration sequence

1. Client calls `POST /v1/payments` with `plan_id` and `Idempotency-Key`.
2. Backend resolves amount/currency and creates internal payment.
3. Backend calls provider with business reference and equivalent idempotency protection.
4. Provider returns hosted payment/next-action data.
5. Customer interacts with provider.
6. Provider posts signed webhook; backend validates and processes it exactly once.
7. Client reads `GET /v1/payments/{payment_id}` for current product state.

## Internal endpoint example

```http
POST /v1/payments HTTP/1.1
Authorization: Bearer <access-token>
Idempotency-Key: 7a9dce3a-5678-4df6-a23d-550cb4a70c2e
Content-Type: application/json

{
  "plan_id": "plan_monthly_standard",
  "return_url": "https://app.example.test/billing/result"
}
```

```json
{
  "payment_id": "pay_01JY6N3R7F9Z2",
  "status": "pending",
  "amount": 2000,
  "currency": "EUR",
  "next_action": {
    "type": "redirect",
    "url": "https://checkout.provider.test/session/example"
  },
  "correlation_id": "req_01JY6N2ZZM"
}
```

Amounts are integer minor units. The server ignores any client-supplied price.

## Status mapping

| Provider concept | Internal status | Access effect |
|---|---|---|
| Created/processing | `pending` | None |
| Authentication required | `requires_action` | None |
| Captured/paid | `succeeded` | Activate or extend exactly once |
| Declined | `failed` | None; recovery may apply |
| Canceled/expired | `canceled` | None |
| Refunded in part/full | `partially_refunded` / `refunded` | Separate policy decision |

Store original provider status and normalized status. Unknown statuses map to a non-success review state, never to success.

## Idempotency

- Require a high-entropy key on payment/refund creation.
- Scope key to authenticated account plus operation; bind it to a canonical request hash.
- The same key and equivalent payload returns the original status/body.
- The same key with a different payload returns `409 IDEMPOTENCY_CONFLICT`.
- Retain keys longer than client and provider retry windows.
- Pass a stable equivalent key/reference to the provider.

## Timeouts and retry logic

- Use bounded connect/read timeouts and exponential backoff with jitter only for safe operations.
- After an ambiguous write timeout, query/reconcile by idempotency or business reference before retrying.
- Do not retry terminal declines as technical failures.
- Respect provider rate-limit headers; open a circuit or degrade safely during sustained failure.
- Run scheduled reconciliation for payments left `pending` beyond the expected window.

## Security notes

- Provider secrets remain server-side in an approved secret store and are rotated.
- Prefer provider-hosted/tokenized collection; do not store full instrument data or security codes.
- TLS is mandatory. Validate provider host/certificate behavior through standard libraries.
- Verify webhook signature over raw bytes before JSON parsing/business processing.
- Restrict, redact, and retain provider payloads according to data classification.
- Alert on signature failures, amount mismatch, credential errors, and unusual success/failure changes.

## Reconciliation and operations

Daily reconciliation compares internal payments with provider reports/API for reference, amount, currency, and final status. Mismatches enter an owned queue with severity and resolution notes. Admin users may inspect status but must not arbitrarily overwrite provider-confirmed financial outcomes.
