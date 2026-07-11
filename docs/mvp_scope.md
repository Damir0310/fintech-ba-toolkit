# MVP Scope

This document defines the practical MVP scope for **PayFlow Subscription App**, the fictional product used across this toolkit.

PayFlow is a fintech-style SaaS product with a free trial, monthly paid subscription, payment provider integration, webhooks, refunds, admin dashboard, and basic product analytics.

## MVP Scope

The MVP focuses on one simple subscription journey:

- User registration and account verification.
- One free trial per user and product.
- Monthly paid subscription after successful payment.
- Hosted payment provider checkout.
- Verified webhook handling for payment and refund events.
- Subscription states: `trialing`, `active`, `past_due`, `canceled`, and `expired`.
- Grace period after failed renewal.
- Full and partial refunds.
- Admin dashboard for users, payments, subscriptions, failed payments, and refunds.
- Basic product metrics: MRR, ARPU, churn, trial-to-paid conversion, retention, failed payment rate, and refund rate.
- PostgreSQL-style analytical queries for core reporting.

## Out of Scope

The MVP intentionally does not cover:

- Annual plans.
- Plan upgrades, downgrades, and proration.
- Multi-currency settlement logic.
- Marketplace payouts.
- Chargebacks and disputes.
- Complex tax handling.
- Accounting ledger replacement.
- Advanced fraud tooling.
- Custom pricing agreements.
- Full customer communication platform.
- General-purpose BI or reporting builder.

## Future Improvements

Possible later improvements:

- Plan change flow with upgrade and downgrade rules.
- Dispute and chargeback handling.
- Multi-currency reporting and exchange-rate logic.
- Event taxonomy and analytics data-quality checks.
- More detailed support case workflow.
- Approval flow for high-value refunds and manual extensions.
- Data retention rules for admin logs and exports.

## Assumptions

- Payment method details are handled by the payment provider, not stored directly by PayFlow.
- Paid access starts only after a verified successful payment event.
- Duplicate provider events are expected and must be handled idempotently.
- Product analytics is based on internal payment, subscription, refund, and event tables.
- Admin users have role-based access, and privileged actions are logged.
- The first release prioritizes clear behavior over broad billing flexibility.

## Risks

- Delayed webhooks may leave users in a pending state longer than expected.
- Duplicate or out-of-order provider events can create incorrect access if idempotency is weak.
- Refunds can distort revenue metrics if gross and net revenue are not separated.
- Manual admin actions can create trust issues if not permissioned and audited.
- Dashboard metrics can be misleading if definitions are not visible.
- Simplified MVP billing rules may need redesign when plan changes or annual billing are added.

## Trade-offs

| Decision | Trade-off |
|---|---|
| Use hosted checkout | Reduces payment-data handling in PayFlow, but limits control over checkout UX |
| Activate access only after verified webhook | Safer entitlement logic, but users may briefly see pending status after checkout |
| Support monthly plans only | Keeps MVP small, but postpones annual billing and proration decisions |
| Keep dashboard focused on operations | Helps support and product teams quickly, but does not replace full BI tooling |
| Require audit logs for manual actions | Adds implementation effort, but protects support, finance, and customer trust |
