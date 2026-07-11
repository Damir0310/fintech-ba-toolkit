# Subscription Lifecycle

This flow describes the PayFlow subscription lifecycle for a single monthly plan with a 14-day trial and provider-confirmed paid activation.

## State definitions

| State | Meaning | Grants access? |
|---|---|---|
| `trialing` | Eligible trial is within its time interval | Yes, trial entitlement |
| `active` | Current paid period is valid | Yes |
| `past_due` | Renewal failed and recovery/grace policy applies | Policy-defined |
| `canceled` | Renewal is stopped; current period may remain valid | Until paid-through date |
| `expired` | No current entitlement remains | No |

## Lifecycle steps

1. Verified eligible user starts a trial; system records `[trial_start, trial_end)`.
2. Before trial end, reminders explain when access changes and how to subscribe.
3. Successful purchase changes the subscription to `active` and sets a paid period.
4. At renewal, a successful payment advances the paid-through date exactly once.
5. A recoverable renewal failure changes status to `past_due` and starts the approved retry/grace policy.
6. Recovered payment returns the subscription to `active`; exhausted recovery causes expiration.
7. Customer cancellation disables future renewal while preserving paid access through period end, unless policy explicitly supports immediate cancellation.
8. A scheduled process moves subscriptions without entitlement to `expired` and removes access idempotently.

```mermaid
stateDiagram-v2
    [*] --> trialing: Eligible trial starts
    trialing --> active: Verified payment succeeds
    trialing --> expired: Trial ends unpaid
    active --> past_due: Renewal fails
    past_due --> active: Verified payment recovered
    past_due --> expired: Recovery exhausted
    active --> canceled: Cancel at period end
    canceled --> active: Cancellation revoked before period end
    canceled --> expired: Paid period ends
    active --> expired: Immediate termination by approved policy
    expired --> [*]
```

## Decision notes

- PayFlow treats `past_due` as a recoverable state, not the same as churn.
- Cancellation stops future renewal but usually preserves access until the paid-through date.
- Expiration removes paid access only when no renewal, grace period, or manual extension applies.

## Transition rules

- A transition requires current state, triggering event, effective timestamp, actor/source, and correlation ID.
- Terminal `expired` subscriptions are not reactivated; a new purchase creates a new subscription unless the domain explicitly chooses otherwise.
- `succeeded` payment events may only advance the period they reference; duplicate events do not extend access twice.
- Cancellation and refund are separate decisions. A refund affects entitlement only through an approved rule.
- UTC timestamps define boundaries; UI may display localized time.

## Scheduled controls

- Reminder job: find approaching trial/period ends and enqueue each message once.
- Renewal job: create at most one renewal collection per subscription period.
- Expiration job: remove entitlement only if no successful concurrent renewal exists.
- Reconciliation job: compare provider results and internal payment/subscription state.

## Analytics events

`trial_started`, `trial_expired`, `subscription_activated`, `renewal_succeeded`, `renewal_failed`, `subscription_canceled`, `subscription_expired`, and `payment_recovered`. Every event includes user/subscription identifiers, plan, event time, effective period, and source; financial properties follow the approved data policy.
