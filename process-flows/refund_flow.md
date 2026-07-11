# Refund Flow

This flow describes how PayFlow handles full and partial refunds while keeping payment history, subscription access, support visibility, and revenue metrics consistent.

## Actors

Customer, support agent, refund approver if required, PayFlow backend, DemoPay provider, finance/reconciliation.

## Preconditions

- Original payment is captured/succeeded and belongs to the customer.
- Remaining refundable amount is positive.
- Request is within policy or has a documented exception.
- Actor has permission for the requested amount and action.

## Flow

1. Customer or support submits payment reference, requested amount, and reason.
2. Backend calculates refundable balance: captured amount minus completed/pending refunds and non-refundable components.
3. Policy engine or authorized reviewer approves or rejects the case.
4. On approval, backend creates one internal refund in `pending` using an idempotency key.
5. Backend requests the provider refund; a timeout is reconciled before retry.
6. Provider returns or later emits `refund.succeeded` / `refund.failed`.
7. Backend verifies the event and updates refund/payment state once.
8. Approved business policy determines whether access remains, shortens, or ends; this is recorded separately.
9. Customer notification is queued and the refund appears in admin/audit views.
10. Finance reconciliation confirms provider and internal amounts.

```mermaid
flowchart TD
    A[Refund requested] --> B{Payment and policy eligible?}
    B -- No --> C[Reject with reason and audit record]
    B -- Yes --> D{Approval required?}
    D -- Yes --> E[Authorized review]
    E -- Rejected --> C
    E -- Approved --> F[Create pending refund]
    D -- No --> F
    F --> G[Send idempotent DemoPay refund request]
    G --> H{Provider outcome}
    H -- Pending --> I[Wait or reconcile]
    I --> H
    H -- Failed --> J[Record failure and safe next action]
    H -- Succeeded --> K[Update refund and payment]
    K --> L[Apply explicit entitlement rule]
    L --> M[Notify and reconcile]
```

## Decision notes

- PayFlow never deletes the original payment record after a refund.
- Fully refunded payments are excluded from net revenue metrics, while partial refunds reduce net revenue by the refunded amount.
- Refund success from DemoPay is treated as provider truth; internal failures are repaired through reconciliation, not by hiding the mismatch.

## Status model

Refund: `requested -> approved -> pending -> succeeded|failed`, or `requested -> rejected`. Payment becomes `partially_refunded` when total successful refunds are below captured amount and `refunded` when equal.

## Rules and controls

- Total pending plus successful refunds cannot exceed captured refundable amount.
- Same refund idempotency key with a different amount is rejected.
- Refund permissions may be tiered by amount; high-value cases may require separation of duties.
- Provider success cannot be rolled back locally. Corrections require a separate audited process.
- Every decision records actor, reason, policy version, amount/currency, timestamps, and references.

## Metrics

Refund request rate, approval rate, refund rate by count/value, time to decision, time to provider completion, failure rate, and policy-exception rate.
