# Payment Acceptance Criteria

These examples define validation conditions for payment behavior in a generic fintech or subscription product.

## Successful Payment

**Scenario:** Confirmed payment activates paid access.

```gherkin
Given a user has selected a paid subscription plan
And the payment attempt is in "pending" status
When the system receives a trusted "payment.succeeded" event from the provider
Then the payment status is updated to "succeeded"
And paid access is activated for the correct product and billing period
And the user can see payment confirmation
And the payment is included in gross revenue reporting
```

**Additional validation:**

- The activation uses the provider payment ID as a unique reference.
- The subscription start and end dates match the selected plan.
- A confirmation notification is queued if notifications are enabled.
- The payment status change is recorded for audit and support review.

## Failed Payment

**Scenario:** Failed payment does not activate paid access.

```gherkin
Given a user has submitted a payment for a paid subscription
And the payment attempt is in "pending" status
When the system receives a trusted "payment.failed" event from the provider
Then the payment status is updated to "failed"
And paid access is not activated
And the user is shown a clear payment failure message
And the failed payment is available for support and analytics review
```

**Additional validation:**

- Existing paid access is not removed unless the failed payment is part of a renewal flow and the grace period has ended.
- The user can retry payment according to product rules.
- Failed payment reporting excludes the attempt from revenue metrics.

## Duplicate Payment Event

**Scenario:** Duplicate provider event does not duplicate activation.

```gherkin
Given a "payment.succeeded" event has already been processed
And paid access has already been activated for the related payment
When the same provider event is received again
Then the system identifies the event as duplicate
And no additional access period is added
And no duplicate revenue entry is created
And the duplicate event is logged safely
```

**Additional validation:**

- The duplicate event receives a successful technical response if the payload is valid.
- Duplicate detection works by provider event ID and payment ID where applicable.
- Concurrent duplicate delivery does not create race-condition side effects.

## Delayed Webhook

**Scenario:** Delayed successful webhook activates access after checkout.

```gherkin
Given a user has completed checkout
And the product has not yet received a trusted provider confirmation
When a delayed "payment.succeeded" webhook is received
Then the payment status is updated to "succeeded"
And paid access is activated from the correct business start date
And the user account reflects the active subscription
And the event processing time is recorded
```

**Additional validation:**

- Client-side redirect alone does not activate paid access.
- If the delayed webhook arrives after a failed status, the system follows the approved status transition rules.
- Support can see the provider event and processing result.

## Canceled Payment

**Scenario:** Canceled payment does not activate paid access.

```gherkin
Given a user starts checkout for a paid subscription
And the payment attempt is created
When the provider or user cancels the payment before confirmation
Then the payment status is updated to "canceled"
And paid access is not activated
And the subscription remains inactive or unchanged
And the user can start a new payment attempt if allowed
```

**Additional validation:**

- Canceled payment attempts are excluded from revenue.
- The user is not shown a successful payment confirmation.
- Any reserved checkout state is cleared or marked as no longer valid.

## Refunded Payment

**Scenario:** Refunded payment updates payment and reporting state.

```gherkin
Given a payment has status "succeeded"
And the payment is linked to a subscription
When the system receives a trusted "refund.succeeded" event for the full payment amount
Then the refund status is updated to "succeeded"
And the payment net revenue amount becomes zero
And the refunded payment is excluded from net revenue metrics
And the refund is visible in admin and support views
```

**Additional validation:**

- The original payment record remains available for history.
- The product follows the agreed access policy for refunded subscriptions.
- Partial refunds reduce net revenue only by the refunded amount.
- Duplicate refund events do not duplicate the refunded amount.
