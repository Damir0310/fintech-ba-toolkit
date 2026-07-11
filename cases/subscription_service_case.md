# Case: PayFlow Subscription Service

## Business context

PayFlow Subscription App offers a 14-day free trial and monthly paid access. Trial, payment, and dashboard requirements are documented together so activation, expiration, conversion, and support behavior follow the same product rules.

## Business goals

- Create a consistent registration-to-paid journey.
- Improve trial-to-paid conversion without obscuring terms.
- Apply access and cancellation rules predictably.
- Measure conversion, MRR, retention, and churn from agreed definitions.

## Users and stakeholders

Prospective users, trial users, subscribers, support agents; Product, Engineering, QA, Analytics, Finance, Security, and Customer Support.

## Scope

Registration/verification, one eligible trial, monthly purchase/renewal, provider-confirmed activation, cancellation at period end, expiration, lifecycle notifications, support visibility, and core product metrics.

## Out of scope

Annual plans, upgrades/downgrades, proration, family accounts, complex promotions, chargeback operations, and accounting-ledger replacement.

## Key requirements

- A verified user may activate one trial; concurrent requests create one subscription.
- Trial runs for `[start, end)` in UTC and ends without hidden extension.
- Server resolves price/currency; provider-hosted payment keeps instrument details out of the product.
- Paid access activates only after a verified success event; duplicates have one effect.
- Cancellation stops renewal but preserves access through the paid-through timestamp.
- Renewal failure follows an approved retry/grace policy, then expires access once.
- Support can view a masked, audited lifecycle timeline.
- Events support canonical conversion, MRR, retention, churn, and failure metrics.

## Decision notes

- PayFlow uses one active trial per user and product. This keeps the MVP simple and makes trial-to-paid conversion easier to interpret.
- Paid access starts from verified provider success. If the webhook is delayed, the user may see a pending state while support can inspect the payment reference and event history.
- Cancellation stops renewal but preserves access through the paid-through timestamp. Immediate termination is kept out of MVP scope because it affects refunds, support policy, and customer communication.
- Refunded payments are excluded from net revenue metrics; access impact is handled by a separate refund/access rule rather than hidden inside analytics.

## Key metrics

Registration completion, trial activation, trial-to-paid conversion, payment success/failure/recovery, MRR, ARPU, paid retention, customer churn, and support handling time.

## Risks

Unclear interval boundaries, duplicate activation/charges, delayed webhook, conflicting entitlement state, misleading immature cohort conversion, excessive admin access, and notification overload.

## Expected result

A traceable lifecycle from business rules through stories, state transitions, APIs, events, tests, dashboards, and runbooks. Customers receive predictable access and communication; the team can explain both individual records and aggregate metrics.
