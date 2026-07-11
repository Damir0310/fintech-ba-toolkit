# Payment Flow

## Purpose

Describe a PayFlow customer-initiated subscription payment while keeping the PayFlow backend authoritative for access and the DemoPay provider authoritative for payment outcome.

## Preconditions

- Customer is authenticated and eligible to buy the selected active plan.
- Server has resolved the current amount and currency.
- Provider configuration and webhook verification are available.

## Main flow

1. Customer confirms plan purchase.
2. Client sends plan ID and a unique idempotency key; it does not send an authoritative price.
3. Backend validates customer, plan, currency, and existing subscription/payment state.
4. Backend creates an internal `pending` payment with a stable business reference.
5. Backend calls the provider using the idempotency key and expected amount/currency.
6. Provider returns next-action data such as a hosted checkout URL.
7. Customer completes provider interaction.
8. Provider sends a signed status webhook.
9. Backend verifies signature, timestamp, event uniqueness, reference, amount, currency, and allowed transition.
10. In one transaction, backend records the event, updates payment, and activates/extends the subscription on success.
11. After commit, the product queues customer notification and analytics events.
12. Redirect/status polling reads the current backend state; it does not independently activate access.

```mermaid
sequenceDiagram
    actor C as Customer
    participant A as PayFlow API
    participant P as DemoPay Provider
    participant W as PayFlow Webhook Worker
    participant N as Notification Queue
    C->>A: Confirm plan (idempotency key)
    A->>A: Validate and create pending payment
    A->>P: Create payment
    P-->>A: Hosted action / provider reference
    A-->>C: Next action
    C->>P: Complete payment
    P->>W: Signed payment event
    W->>W: Verify, deduplicate, validate transition
    W->>A: Persist payment + subscription outcome
    A-->>N: Queue confirmation after commit
    C->>A: Read current status
    A-->>C: Pending, action required, success, or failure
```

## Decision notes

- PayFlow does not activate access from the checkout redirect. The redirect only tells the user that checkout finished.
- A verified `payment.succeeded` webhook activates or extends access once.
- If DemoPay sends the same event twice, PayFlow acknowledges it without repeating subscription, revenue, or notification changes.

## Outcome mapping

| Provider outcome | Internal payment | Subscription/access | Customer action |
|---|---|---|---|
| Processing | `pending` | No new paid access | Wait; safe status refresh |
| Authentication needed | `requires_action` | No new paid access | Continue same attempt |
| Captured | `succeeded` | Activate/extend once | View confirmation |
| Declined | `failed` | No activation | Choose allowed retry/method |
| Canceled/expired | `canceled` | No activation | Start a new attempt if eligible |

## Controls and exceptions

- A duplicate idempotent request returns the original business result.
- A duplicate webhook returns 2xx after recognizing it; no side effects repeat.
- An amount/currency/reference mismatch is quarantined and alerted, never used to activate access.
- If provider response times out, reconcile by idempotency/business reference before starting another payment.
- If notification fails, financial/subscription state remains committed and notification retries independently.

## Observability

Track creation latency, provider latency, state counts, success/failure rate, webhook verification rejection, duplicate events, webhook lag, and reconciliation mismatches by provider/method without exposing sensitive values.
