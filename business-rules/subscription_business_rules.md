# Subscription Business Rules

These rules define how trials, paid subscriptions, renewals, expiration, grace periods, and cancellation behavior work in **PayFlow Subscription App**.

## SUB-BR-001: One Active Trial per User and Product

**Rule ID:** SUB-BR-001

**Rule name:** One active trial per user and product

**Description:** A user may have only one active or completed trial for the same product, unless an authorized business exception is recorded.

**Business reason:** Trial limits protect pricing logic, reduce abuse, and keep conversion metrics reliable.

**Example:** A PayFlow user starts a 14-day trial for the Core plan. After the trial ends, the same user cannot start another Core trial with the same account.

**Edge cases:**

- User deletes and recreates an account.
- User has trials for multiple products.
- Trial is canceled before the first login.
- Support grants a manual trial extension.

**Notes for developers / QA:**

- Define trial uniqueness by user ID and product ID.
- Consider whether account-level, email-level, or payment-method-level checks are needed.
- Test trial attempts after expiration, cancellation, and account reactivation.
- Keep manual exceptions auditable.

**Decision notes:**

- PayFlow keeps trial eligibility simple in the MVP: one trial per user and product.
- More advanced abuse prevention is listed as a future improvement, not hidden inside this rule.

## SUB-BR-002: Paid Subscription Starts After Confirmed Payment

**Rule ID:** SUB-BR-002

**Rule name:** Paid subscription starts after confirmed payment

**Description:** A paid subscription must start only after a trusted payment confirmation is received.

**Business reason:** Paid entitlement should match confirmed payment status so access, revenue, and support records remain consistent.

**Example:** A user chooses a monthly plan and submits payment. The subscription remains pending until the provider confirms success. After confirmation, the subscription becomes active and the paid access period starts.

**Edge cases:**

- Payment confirmation arrives after the user leaves the checkout page.
- Provider sends a pending status before success.
- Payment succeeds after the trial already expired.
- User submits multiple payment attempts.

**Notes for developers / QA:**

- Use provider-confirmed success as the activation trigger.
- Store pending subscription state separately from active state.
- Test delayed webhooks and multiple payment attempts.
- Ensure the user interface explains pending payment clearly.

**Decision notes:**

- PayFlow accepts a temporary pending state after checkout because verified provider confirmation is safer than trusting a redirect.
- Delayed successful webhooks must be visible in admin tools so support can explain the state to a customer.

## SUB-BR-003: Expired Subscription Removes Paid Access

**Rule ID:** SUB-BR-003

**Rule name:** Expired subscription removes paid access

**Description:** When a subscription reaches its expiration date without renewal, paid access must be removed according to the product access policy.

**Business reason:** Access control must follow subscription entitlement. Expired subscriptions should not retain paid capabilities unless a grace period or manual extension applies.

**Example:** A monthly subscription ends on April 30 and renewal payment is not confirmed. On May 1, paid features are disabled and the user is moved to an expired state.

**Edge cases:**

- Expiration job runs late.
- Renewal payment succeeds shortly after expiration.
- User has access through another plan or team account.
- Manual extension exists for the same subscription.

**Notes for developers / QA:**

- Define timezone and boundary behavior for expiration.
- Test access removal in the application, API, and background jobs.
- Avoid deleting historical subscription records.
- Log expiration actions for support review.

**Decision notes:**

- PayFlow keeps expired subscription records for analytics and support history.
- Access removal must be idempotent because scheduled jobs may retry.

## SUB-BR-004: Grace Period for Failed Renewal

**Rule ID:** SUB-BR-004

**Rule name:** Grace period for failed renewal

**Description:** If a renewal payment fails, the product may keep paid access active for a defined grace period before expiration.

**Business reason:** A grace period reduces accidental churn caused by temporary card issues, provider downtime, or customer action delays.

**Example:** A monthly renewal fails on June 1. The user keeps paid access for three days while the system retries payment and sends notifications. If no payment succeeds by June 4, the subscription expires.

**Edge cases:**

- Retry succeeds during the grace period.
- User updates payment method after the final retry.
- Provider reports a late success after expiration.
- User cancels during the grace period.

**Notes for developers / QA:**

- Define grace period duration and retry schedule.
- Show clear subscription state such as `past_due` rather than hiding the issue.
- Test access during and after the grace period.
- Ensure metrics can distinguish voluntary churn from failed-payment churn.

**Decision notes:**

- The MVP uses a grace period to avoid accidental churn from temporary payment problems.
- The dashboard should show `past_due` subscriptions separately from active and expired subscriptions.

## SUB-BR-005: Cancellation Behavior

**Rule ID:** SUB-BR-005

**Rule name:** Cancellation behavior

**Description:** Cancellation should stop future renewals but should not remove paid access before the end of the already paid period, unless the product policy explicitly states otherwise.

**Business reason:** Customers who have paid for a billing period usually expect access until the period ends. Clear cancellation behavior reduces support issues and reporting ambiguity.

**Example:** A user cancels a monthly plan on July 10 after paying for access through July 31. The subscription is marked as canceled with no future renewal, but paid access remains active until July 31.

**Edge cases:**

- User cancels during a free trial.
- User requests immediate cancellation and refund.
- Renewal is already in progress when cancellation is submitted.
- User reactivates before the paid period ends.

**Notes for developers / QA:**

- Distinguish `cancel_at_period_end` from immediate termination.
- Confirm whether trial cancellation ends access immediately.
- Test cancellation near billing cut-off time.
- Display the final access date in user and admin views.

**Decision notes:**

- PayFlow cancellation is period-end by default.
- Immediate cancellation with refund is treated as a separate support/refund decision, not a standard self-service MVP flow.
