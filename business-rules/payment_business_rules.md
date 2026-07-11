# Payment Business Rules

These rules define how payment events affect access, status, reporting, and operational trust in **PayFlow Subscription App**. PayFlow uses a fictional provider, `DemoPay`, to illustrate hosted checkout, verified webhooks, refunds, and reconciliation.

## PAY-BR-001: Successful Payment Activates Access Only Once

**Rule ID:** PAY-BR-001

**Rule name:** Successful payment activates access only once

**Description:** A confirmed successful payment may activate paid access only one time for the related user, product, and billing period.

**Business reason:** Payment systems may send duplicate confirmations or retries. Access must remain consistent and should not be extended multiple times for one payment.

**Example:** A payment with `payment_id = pay_123` is confirmed for a monthly subscription. The system activates access from March 1 to March 31. If the same confirmation is received again, the access period remains unchanged.

**Edge cases:**

- The same payment confirmation arrives through both API response and webhook.
- The webhook is retried after a timeout.
- The provider sends the same event with a different delivery ID.
- The activation job succeeds but the webhook handler returns an error.

**Notes for developers / QA:**

- Store the provider payment ID and processed event ID.
- Make activation idempotent by checking whether the payment has already activated access.
- Test duplicate webhook delivery and repeated API callbacks.
- Verify that access duration, subscription status, and audit logs are not duplicated.

**Decision notes:**

- PayFlow prefers a short pending state over early activation from a checkout redirect.
- Access activation belongs to the verified webhook/reconciliation path, not the browser return page.

## PAY-BR-002: Duplicate Webhook Must Not Duplicate Activation

**Rule ID:** PAY-BR-002

**Rule name:** Duplicate webhook must not duplicate activation

**Description:** If a webhook event has already been processed, the system must acknowledge the duplicate without repeating the business action.

**Business reason:** Webhook providers commonly retry events until they receive a successful response. Duplicate processing can create incorrect access, revenue, notifications, and support records.

**Example:** The provider sends `payment.succeeded` with `event_id = evt_987`. The system processes it and activates access. If the same `event_id` arrives again, the handler records it as duplicate and returns success without changing subscription dates.

**Edge cases:**

- Same event ID arrives with the same payload.
- Same payment ID arrives in a new event after reconciliation.
- Event arrives after manual support correction.
- Duplicate event arrives during high system load.

**Notes for developers / QA:**

- Use a unique constraint on provider event ID where possible.
- Log duplicate events separately from failed events.
- Return a success response for safe duplicate deliveries.
- Test concurrent duplicate deliveries to avoid race conditions.

**Decision notes:**

- Duplicate DemoPay events are expected operational noise, not an incident by themselves.
- The important control is that subscription dates, revenue, refunds, and notifications do not repeat.

## PAY-BR-003: Failed Payment Must Not Activate Paid Access

**Rule ID:** PAY-BR-003

**Rule name:** Failed payment must not activate paid access

**Description:** A payment with failed, declined, expired, canceled, or unknown final status must not activate paid access.

**Business reason:** Access should be granted only after payment is confirmed. Failed payments must not create paid entitlement or inflate revenue metrics.

**Example:** A user attempts to subscribe, but the provider returns `payment_failed`. The subscription remains inactive or in grace period, depending on the existing state, and no new paid access is granted.

**Edge cases:**

- Provider sends `payment.processing` before `payment.failed`.
- User retries payment with a new payment ID.
- Payment fails after a temporary authorization hold.
- A failed renewal occurs for a user already in an active paid period.

**Notes for developers / QA:**

- Separate payment attempt status from subscription access status.
- Define how failed renewal differs from failed first payment.
- Test that failed payments do not create active subscription records.
- Verify that notifications explain next steps without implying paid access.

**Decision notes:**

- A failed first payment leaves PayFlow without paid access.
- A failed renewal can enter `past_due` only if the subscription already had a valid paid period and the grace policy applies.

## PAY-BR-004: Refunded Payment Must Be Excluded from Revenue Metrics

**Rule ID:** PAY-BR-004

**Rule name:** Refunded payment must be excluded from revenue metrics

**Description:** Fully refunded payments must be excluded from net revenue metrics. Partially refunded payments must contribute only the non-refunded amount.

**Business reason:** Product and finance dashboards should reflect revenue that the business retains, not gross payment volume before refunds.

**Example:** A user pays 20.00 USD and later receives a full refund. The payment should not contribute to net MRR or net revenue. If 5.00 USD is refunded, only 15.00 USD contributes to net revenue calculations.

**Edge cases:**

- Refund occurs in a later reporting period than the original payment.
- Refund succeeds at the provider but analytics data is delayed.
- Partial refunds occur more than once for the same payment.
- Payment is refunded after subscription access has already expired.

**Notes for developers / QA:**

- Store gross amount, refunded amount, and net amount separately.
- Keep refund status and payment status available for analytics.
- Test revenue queries with full and partial refunds.
- Confirm whether historical reports should be restated or adjusted in the refund period.

**Decision notes:**

- PayFlow reports both gross and net revenue in examples because refund timing can otherwise make product metrics misleading.
- Fully refunded payments remain in payment history but do not count toward net revenue.

## PAY-BR-005: Payment Status Must Be Updated Only from Trusted Provider Events

**Rule ID:** PAY-BR-005

**Rule name:** Payment status must be updated only from trusted provider events

**Description:** Payment status may be changed only through verified provider responses, verified webhooks, trusted internal reconciliation jobs, or authorized operational tooling.

**Business reason:** Payment status controls access, revenue, support decisions, and customer communication. Untrusted updates can create financial and operational risk.

**Example:** A frontend screen reports that a payment is successful, but no verified provider confirmation exists. The system shows a pending state until the backend receives a trusted confirmation.

**Edge cases:**

- Frontend receives a success redirect before webhook delivery.
- Webhook signature verification fails.
- Provider status conflicts with an existing internal status.
- Support team requests a manual correction after provider reconciliation.

**Notes for developers / QA:**

- Verify webhook signatures before processing events.
- Treat client-side redirects as user experience signals, not payment truth.
- Record status change source, timestamp, actor, and reason.
- Test invalid signatures, stale events, and conflicting status transitions.

**Decision notes:**

- Support users may view provider references and reconciliation status, but they should not directly mark a payment as successful in the MVP.
- Manual correction, if later added, needs permissions, reason capture, and an audit trail.
