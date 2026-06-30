# API Error Handling

## Standard error envelope

```json
{
  "error": {
    "code": "PAYMENT_NOT_REFUNDABLE",
    "message": "This payment has no refundable balance.",
    "details": [],
    "retryable": false,
    "correlation_id": "req_01JY6QDM2P"
  }
}
```

Codes are stable machine contracts. Messages are safe for users or operators and must not expose secrets, provider internals, stack traces, or sensitive account existence.

## HTTP and domain codes

| HTTP | Code | Meaning | Client behavior |
|---:|---|---|---|
| 400 | `MALFORMED_REQUEST` | Body cannot be parsed | Correct request; do not retry unchanged |
| 401 | `AUTHENTICATION_REQUIRED` | Missing/invalid credentials | Re-authenticate |
| 403 | `ACTION_NOT_ALLOWED` | Authenticated but unauthorized | Do not retry without access change |
| 404 | `RESOURCE_NOT_FOUND` | Resource absent or intentionally concealed | Check safe identifier |
| 409 | `IDEMPOTENCY_CONFLICT` | Key reused for a different operation | Generate key only for a genuinely new operation |
| 409 | `INVALID_STATE_TRANSITION` | Action conflicts with current state | Refresh resource and decide again |
| 422 | `VALIDATION_ERROR` | Fields fail business/input rules | Correct listed fields |
| 422 | `TRIAL_NOT_ELIGIBLE` | Trial rule not met | Offer paid plans |
| 422 | `PAYMENT_NOT_REFUNDABLE` | No eligible refundable balance | Explain policy / support path |
| 429 | `RATE_LIMITED` | Request limit reached | Honor `Retry-After` |
| 502 | `PROVIDER_ERROR` | Invalid/upstream provider response | Retry only if response says retryable |
| 503 | `SERVICE_UNAVAILABLE` | Temporary inability to process | Back off with same idempotency key |
| 504 | `PROVIDER_TIMEOUT` | Outcome may be uncertain | Poll/reconcile; never start duplicate write blindly |

## Validation details

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "One or more fields are invalid.",
    "details": [
      {"field": "currency", "reason": "unsupported_value"}
    ],
    "retryable": false,
    "correlation_id": "req_01JY6QF11R"
  }
}
```

Return allow-listed field names and reason codes. Do not echo credentials or full sensitive values.

## Retry policy

- Retry `429`, selected `5xx`, and network failures with exponential backoff, jitter, and a cap.
- Honor `Retry-After`; use a retry budget to prevent storms.
- Retry mutations only with the same idempotency key.
- Treat timeouts after sending a write as ambiguous: query by business reference before retry.
- Do not retry validation, permission, hard decline, or state conflict without a changed condition.
- Circuit-break sustained provider failures and expose a safe pending/unavailable experience.

## Logging and monitoring

Log code, HTTP status, route template, correlation ID, safe entity reference, latency, retry attempt, and provider category. Never use raw card/payment instrument data, access tokens, secrets, or unnecessary payloads. Alert on error-rate/latency thresholds, financial mismatch, authentication spikes, and exhausted retries.

## Compatibility

Adding a new error code is usually backward compatible if clients handle unknown codes generically. Changing meaning, HTTP mapping, or required envelope fields is a contract change and requires version/migration review.
