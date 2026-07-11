# Subscription Acceptance Criteria

These examples define validation conditions for PayFlow trials, paid subscription activation, renewal, cancellation, grace periods, and expired access.

## Trial Activation

**Scenario:** Eligible user activates a free trial.

```gherkin
Given a user is registered
And the user has not used a trial for the selected product
When the user activates the trial
Then a trial subscription is created
And the subscription status is set to "trialing"
And the trial start and end dates are recorded
And trial access is enabled for the selected product
```

**Additional validation:**

- A user cannot start a second active trial for the same product.
- Trial duration follows the configured product rule.
- Trial activation is visible in user and admin subscription history.

## Trial Expiration

**Scenario:** Trial access expires when no payment is confirmed.

```gherkin
Given a user has an active trial subscription
And the trial end date has passed
And no successful payment is linked to the subscription
When the trial expiration process runs
Then the subscription status is updated to "expired"
And trial access is removed
And the user is prompted to choose a paid plan
```

**Additional validation:**

- Expiration uses the agreed timezone and date boundary.
- Trial history remains available for reporting.
- Trial-to-paid conversion metrics count the user as not converted unless a paid payment is confirmed.

## Paid Subscription Activation

**Scenario:** Confirmed payment activates paid subscription.

```gherkin
Given a user has selected a paid subscription plan
And a successful payment confirmation has been received
When the subscription activation process runs
Then the subscription status is set to "active"
And paid access is enabled
And the billing period start and end dates are recorded
And the active subscription is visible in the admin dashboard
```

**Additional validation:**

- The subscription is linked to the successful payment.
- Activation does not occur for failed, canceled, pending, or untrusted payment states.
- The user can see the current plan and next renewal date.

## Renewal

**Scenario:** Successful renewal extends subscription access.

```gherkin
Given a user has an active paid subscription
And the subscription is due for renewal
When DemoPay confirms a successful renewal payment
Then the subscription remains "active"
And the paid access end date is extended by the correct billing period
And the renewal payment is linked to the subscription
And the renewal is included in subscription revenue reporting
```

**Additional validation:**

- Renewal does not create a second active subscription for the same user and product.
- Duplicate renewal events do not extend access more than once.
- The next billing date is recalculated correctly.

## Cancellation

**Scenario:** User cancels subscription at period end.

```gherkin
Given a user has an active paid subscription
And the product policy allows access until the end of the paid period
When the user cancels the subscription
Then the subscription is marked to cancel at period end
And future renewal is disabled
And paid access remains active until the current period end date
And the user can see the final access date
```

**Additional validation:**

- Cancellation is recorded with timestamp and source.
- Admin users can see cancellation status.
- If the user reactivates before period end, the subscription follows the defined reactivation rule.

## Grace Period

**Scenario:** Failed renewal starts grace period.

```gherkin
Given a user has an active paid subscription
And the renewal payment fails
When the failed renewal event is processed
Then the subscription status is updated to "past_due"
And paid access remains active during the configured grace period
And the user is notified that payment action is needed
And retry attempts follow the configured schedule
```

**Additional validation:**

- Access is removed if the grace period ends without successful payment.
- A successful retry restores or keeps the subscription as "active".
- Analytics can distinguish failed-payment recovery from churn.

## Expired Access

**Scenario:** Subscription access ends after expiration.

```gherkin
Given a subscription is past its paid period end date
And no grace period, renewal, or manual extension applies
When the expiration process runs
Then the subscription status is updated to "expired"
And paid access is disabled
And the user is shown the available upgrade or renewal option
And the expired state is visible in admin reporting
```

**Additional validation:**

- Historical subscription and payment records remain unchanged.
- API access checks reject paid-only actions for the expired subscription.
- Expiration is included in churn and retention analysis according to metric definitions.
