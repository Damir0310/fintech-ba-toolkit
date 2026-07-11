# Refund Business Rules

These rules define how refunds should affect payment status, subscription access, customer communication, support operations, and analytics.

## REF-BR-001: Full Refund

**Rule ID:** REF-BR-001

**Rule name:** Full refund

**Description:** A full refund returns the complete paid amount to the customer and sets the payment net revenue amount to zero.

**Business reason:** Full refunds should remove the payment from retained revenue and create clear support and reporting records.

**Example:** A user paid 30.00 USD for a monthly subscription and receives a full refund. The payment remains in history, but net revenue is 0.00 USD and refund status is marked as succeeded.

**Edge cases:**

- Refund is requested after the subscription period has started.
- Refund is requested after the subscription period has ended.
- Provider fee is not returned to the business.
- Multiple refund attempts are submitted for the same payment.

**Notes for developers / QA:**

- Do not delete the original payment record.
- Store refund amount, provider refund ID, reason, status, and timestamp.
- Confirm whether access should end immediately or at period end.
- Test reporting impact for full refunds.

## REF-BR-002: Partial Refund

**Rule ID:** REF-BR-002

**Rule name:** Partial refund

**Description:** A partial refund returns part of the paid amount and keeps the remaining amount as net revenue.

**Business reason:** Partial refunds support goodwill credits, pricing adjustments, service issues, and support-approved corrections without reversing the entire payment.

**Example:** A user paid 40.00 USD and receives a 10.00 USD partial refund. The payment net revenue becomes 30.00 USD.

**Edge cases:**

- Multiple partial refunds are applied to one payment.
- Total refunded amount would exceed original payment amount.
- Partial refund is requested for a payment already fully refunded.
- Subscription access remains active after a partial refund.

**Notes for developers / QA:**

- Validate that cumulative refunds cannot exceed the captured payment amount.
- Track each refund as a separate record linked to the payment.
- Test analytics using gross, refunded, and net amounts.
- Confirm whether partial refunds change subscription status.

## REF-BR-003: Duplicate Payment Refund

**Rule ID:** REF-BR-003

**Rule name:** Duplicate payment refund

**Description:** If a customer is charged more than once for the same product and billing period, the duplicate payment should be refunded while preserving one valid paid period.

**Business reason:** Duplicate charges create customer trust issues and inaccurate revenue. The business should keep only the legitimate charge for the billing period.

**Example:** A user is charged twice for the same monthly plan because two payment attempts succeed. One payment remains valid and the duplicate payment is refunded.

**Edge cases:**

- Duplicate payments have different provider payment IDs.
- Duplicate payments are in different currencies.
- Duplicate charge is detected after subscription access has already been extended twice.
- User requests refund of both payments.

**Notes for developers / QA:**

- Compare user, product, plan, billing period, and provider references.
- Ensure subscription access is not shortened below the valid paid period.
- Record which payment is retained and which payment is refunded.
- Test duplicate payment detection and manual support resolution.

## REF-BR-004: Provider Rejected Refund

**Rule ID:** REF-BR-004

**Rule name:** Provider rejected refund

**Description:** If the payment provider rejects a refund request, the internal refund status must be marked as rejected and the original payment status must not be changed to refunded.

**Business reason:** Internal records should match provider outcome. A rejected refund should not reduce revenue or change customer entitlement as if the refund succeeded.

**Example:** Support requests a refund, but the provider rejects it because the payment is outside the allowed refund window. The refund record is marked `rejected`, and the payment remains captured.

**Edge cases:**

- Provider rejection reason is missing.
- Refund request times out and final status is unknown.
- Support retries with a corrected refund amount.
- Customer receives a separate manual credit outside the provider flow.

**Notes for developers / QA:**

- Store rejection reason and provider response.
- Distinguish rejected refunds from pending or failed technical attempts.
- Do not update revenue metrics until refund success is confirmed.
- Test rejected refund handling in admin and support views.

## REF-BR-005: Refund Succeeded but Internal Status Was Not Updated

**Rule ID:** REF-BR-005

**Rule name:** Refund succeeded but internal status was not updated

**Description:** If the provider confirms a successful refund but the internal system did not update correctly, reconciliation must identify and repair the mismatch.

**Business reason:** Provider truth and internal records must remain aligned for support, reporting, financial review, and customer communication.

**Example:** A refund succeeds at the provider, but the webhook processing job fails. A reconciliation job later compares provider data with internal records and updates the refund and payment net revenue fields.

**Edge cases:**

- Webhook failed due to temporary system outage.
- Provider success event arrives before the internal refund request is stored.
- Manual correction was already applied by support.
- Analytics loaded the old payment status before correction.

**Notes for developers / QA:**

- Build reconciliation checks for provider refund status versus internal status.
- Keep corrections auditable with source, timestamp, and reason.
- Test late webhook delivery and reconciliation repair.
- Confirm whether corrected metrics are restated or adjusted in the current period.
