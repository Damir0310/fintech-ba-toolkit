# Failed Payment and Recovery Flow

## Purpose

Recover legitimate recurring revenue without obscuring access rules or repeatedly charging customers in unsafe ways.

## Failure categories

| Category | Example | Retry policy |
|---|---|---|
| Customer action required | Authentication incomplete | Continue same attempt; prompt customer |
| Temporary technical | Timeout, provider unavailable | Reconcile, then bounded technical retry |
| Soft decline | Temporary issuer rejection | Retry on approved schedule |
| Hard decline | Invalid/closed method | Do not automated-retry; request new method |
| Configuration/data | Unsupported currency, invalid merchant setup | Stop and alert operations |

## Flow

1. Verified provider event or synchronous response reports a non-success outcome.
2. Backend normalizes provider code into an internal category; raw detail remains restricted.
3. Backend records the attempt without overwriting prior successful history.
4. If customer action is required, expose a continuation action for the same attempt.
5. If a renewal soft-fails, set subscription to `past_due` and calculate grace/retry schedule.
6. Notify the customer with a safe explanation, next action, and date access may change.
7. Before each retry, confirm subscription still needs collection and no success/refund/cancellation superseded it.
8. A recovered payment activates/continues access and cancels remaining retries.
9. When attempts or grace are exhausted, expire access once and notify the customer.
10. Reconciliation detects missing/out-of-order events and routes unresolved mismatches to operations.

```mermaid
flowchart TD
    A[Non-success payment result] --> B[Normalize and record attempt]
    B --> C{Category}
    C -- Action required --> D[Prompt continuation]
    C -- Technical uncertainty --> E[Reconcile before retry]
    C -- Soft decline --> F[Set past due and schedule retry]
    C -- Hard decline --> G[Request new method]
    C -- Configuration --> H[Stop and alert operations]
    D --> I{Payment recovered?}
    E --> I
    F --> I
    G --> I
    I -- Yes --> J[Active; cancel retries; confirm]
    I -- No, attempts remain --> F
    I -- No, policy exhausted --> K[Expire access and notify]
```

## Example retry policy

Illustrative only: retry on days 1, 3, and 5 after a soft decline, with access during a five-day grace period. Hard declines and configuration errors are excluded. Product, finance, provider, and customer-experience owners must approve the actual schedule.

## Safeguards

- One scheduled attempt per subscription/period/retry number.
- Cancel queued retries after success, cancellation, or manual resolution.
- Never retry an ambiguous timeout with a new business reference before reconciliation.
- Cap notifications and provide preference-compliant channels.
- Audit manual retry/mark-paid actions and restrict them by role.

## Measures

Initial failure rate, recovery rate, attempts per recovery, involuntary churn, time to recovery, failure category distribution, and duplicate-attempt incidents.
