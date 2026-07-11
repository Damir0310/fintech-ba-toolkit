# Payment Integration Questions

These questions help clarify payment provider integration behavior before implementation.

## Payment Statuses

- What provider payment statuses can be received, and what internal status should each one map to?
- Which payment statuses are final, and which statuses are temporary?
- Can a payment move from failed or canceled back to succeeded, or is a new payment attempt required?
- Which status should be shown to the user while the provider is still processing the payment?
- Which payment status should block paid access activation?

## Webhook Timing

- Which webhook events are required for the first release?
- What is the expected time between checkout completion and webhook delivery?
- What should the product show if the user returns from checkout before the webhook arrives?
- How long should the system keep a payment in pending status before marking it for review?
- Should delayed successful webhooks activate access retroactively from checkout time or from confirmation time?

## Duplicate Events

- What unique provider fields can be used to identify duplicate webhook events?
- Should duplicate valid webhooks return a success response to the provider?
- How should the system handle the same payment ID appearing in more than one event?
- What logs or audit records are needed for duplicate event processing?
- How should concurrent duplicate deliveries be tested?

## Provider Timeouts

- What should happen if payment creation succeeds at the provider but the internal API request times out?
- How should the user experience handle an unknown payment state?
- Should the system retry provider API calls automatically, and if so, how many times?
- When should a timed-out payment attempt be sent to reconciliation?
- Which timeout scenarios require support visibility?

## Failed Payments

- Which failure reasons should be shown to users, and which should be shown only internally?
- Should users be allowed to retry the same payment attempt or start a new one?
- How should failed first payments differ from failed renewal payments?
- Which failed payment events should trigger notifications?
- How long should failed payment records remain visible in admin tools?

## Refunds

- Which refund types are supported: full, partial, or both?
- Who can initiate refunds, and from which tool or workflow?
- Should refunded subscriptions lose access immediately or at period end?
- How should the product handle refunds that succeed at the provider but fail internally?
- What refund reason codes are required for support and reporting?

## Idempotency

- Which API calls require an idempotency key?
- Who generates the idempotency key: client, backend, or integration layer?
- How long should idempotency keys remain valid?
- What response should be returned when a request with the same idempotency key is repeated?
- How should idempotency behavior be tested for payment creation, activation, and refunds?

## Reconciliation

- Which provider data should be reconciled against internal records?
- How often should reconciliation run?
- Which mismatches should be fixed automatically, and which require manual review?
- What should happen when provider status and internal status conflict?
- Which reconciliation results should appear in the admin dashboard?

## User Notifications

- Which payment events should trigger user notifications?
- Should users receive notifications for pending, succeeded, failed, refunded, and canceled payments?
- What channel should be used for each notification type?
- Should notifications be sent before or after internal state is updated?
- How should duplicate events avoid duplicate customer notifications?
