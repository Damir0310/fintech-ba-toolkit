# Subscription Logic Questions

These questions help clarify subscription behavior before requirements, development, QA, and launch.

## Trial Rules

- Who is eligible for a free trial?
- Is the trial limited by user account, email, product, payment method, or organization?
- How long is the trial period for each product or plan?
- Can a trial be extended manually, and who can approve that extension?
- What happens if a user cancels during the trial?
- Should trial users receive reminders before the trial expires?

## Grace Period

- Is there a grace period after failed renewal?
- How long does the grace period last?
- Does paid access remain fully available during the grace period?
- Which payment retry schedule applies during the grace period?
- What user notifications should be sent during the grace period?
- What status should be shown in the admin dashboard during the grace period?

## Renewal Behavior

- When is renewal payment attempted relative to the subscription end date?
- Should renewal extend access from the current end date or from the payment confirmation date?
- What happens if a renewal payment is delayed but later succeeds?
- How should duplicate renewal confirmations be handled?
- What happens if a user has more than one active subscription for the same product?

## Cancellation

- Does cancellation take effect immediately or at the end of the paid period?
- Can a user cancel during a trial?
- Can a user reactivate after cancellation but before period end?
- Should cancellation trigger a notification?
- What cancellation reason data should be collected?
- How should cancellation affect churn reporting?

## Plan Changes

- Can users upgrade, downgrade, or switch plans?
- Do plan changes take effect immediately or at the next billing period?
- Is proration required for mid-cycle plan changes?
- What happens if payment for an upgrade fails?
- How should plan changes appear in subscription history and analytics?
- Which plan change actions require confirmation before submission?

## Access Expiration

- What exact date and time should access expire?
- Which timezone should be used for expiration logic?
- What product features are disabled after expiration?
- Should users keep access to invoices, payment history, or account settings after expiration?
- How should expired access be reflected in APIs and admin tools?
- What message should users see when trying to access paid features after expiration?

## Manual Extensions

- Who can manually extend subscription access?
- What maximum extension duration is allowed?
- Is a reason required for every manual extension?
- Can a manual extension be applied to expired subscriptions?
- How should manual extensions affect churn, retention, and revenue metrics?
- What audit log fields are required for manual extension actions?
