# Refund Acceptance Criteria

These examples define validation conditions for refund handling in a generic payment or subscription product.

## Full Refund

**Scenario:** Full refund is processed successfully.

```gherkin
Given a payment has status "succeeded"
And the payment has not already been fully refunded
When a full refund is confirmed by the provider
Then the refund status is updated to "succeeded"
And the refunded amount equals the original captured amount
And the payment net revenue amount becomes zero
And the refund is visible in payment history and admin views
```

**Additional validation:**

- The original payment record is not deleted.
- Access behavior follows the approved refund policy.
- Net revenue reporting excludes the fully refunded payment.

## Partial Refund

**Scenario:** Partial refund reduces net revenue.

```gherkin
Given a payment has status "succeeded"
And the payment has remaining refundable amount
When a partial refund is confirmed by the provider
Then the refund status is updated to "succeeded"
And the refunded amount is added to total refunded amount
And the payment net revenue amount is reduced by the refund amount
And the payment remains visible as partially refunded
```

**Additional validation:**

- Cumulative refund amount cannot exceed original captured amount.
- Multiple partial refunds are recorded as separate refund records.
- Subscription access changes only if the product policy requires it.

## Duplicate Payment Refund

**Scenario:** Duplicate charge is refunded while one valid payment remains.

```gherkin
Given a user has two successful payments for the same product and billing period
And one payment is identified as duplicate
When the duplicate payment refund is confirmed by the provider
Then the duplicate payment is marked as refunded
And one valid payment remains linked to the subscription period
And the subscription access period is not duplicated
And net revenue includes only the valid payment
```

**Additional validation:**

- The retained payment and refunded payment are clearly linked in support notes or audit history.
- The user is not granted two billing periods for one intended subscription period.
- Reporting does not count the duplicate charge as retained revenue.

## Rejected Refund

**Scenario:** Provider rejects refund request.

```gherkin
Given a refund request has been submitted for a succeeded payment
When the provider rejects the refund request
Then the refund status is updated to "rejected"
And the original payment status remains unchanged
And the payment net revenue amount remains unchanged
And the rejection reason is visible to authorized admin users
```

**Additional validation:**

- A rejected refund is not reported as refunded revenue.
- Support users can see whether a new refund attempt is allowed.
- The provider response is logged for reconciliation and support review.

## Refund Webhook Received Twice

**Scenario:** Duplicate refund webhook does not duplicate refund amount.

```gherkin
Given a refund webhook has already been processed
And the refunded amount has already been applied to the payment
When the same refund webhook is received again
Then the system identifies the event as duplicate
And the refunded amount is not applied again
And the refund status remains unchanged
And the duplicate event is logged safely
```

**Additional validation:**

- Duplicate detection uses provider refund ID and provider event ID where available.
- The handler returns a safe technical response for valid duplicate delivery.
- Analytics and payment history do not show duplicated refund records.
