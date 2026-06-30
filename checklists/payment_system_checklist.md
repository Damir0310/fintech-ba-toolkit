# Payment System Checklist

## Product and money rules

- [ ] Server is authoritative for plan, price, discount, tax/fee treatment, amount, and currency.
- [ ] Amounts use integer minor units with currency-specific validation/rounding.
- [ ] Supported methods, markets, limits, and customer eligibility are explicit.
- [ ] Authorization/capture timing and the access-granting status are agreed.
- [ ] Trial, renewal, cancellation, grace, expiration, refund, and dispute policies are documented.

## Payment safety

- [ ] Creation/refund operations require idempotency and bind key to request/account.
- [ ] Ambiguous timeouts are reconciled before a new write attempt.
- [ ] Provider and internal status mapping handles unknown/out-of-order states safely.
- [ ] Access changes only after verified authoritative success.
- [ ] Duplicate event/request tests prove no duplicate charge, access, notification, or analytics event.

## Webhooks and reconciliation

- [ ] Signature, timestamp, replay, event ID, schema, amount, currency, and reference are validated.
- [ ] Event storage and business changes are durable before acknowledgment.
- [ ] Failed processing retries with cap/dead-letter ownership; manual replay is restricted/audited.
- [ ] Daily reconciliation covers missing, long-pending, mismatched, refund, and settlement records.
- [ ] Financial mismatches have severity, queue, owner, SLA, and escalation.

## Security and access

- [ ] Provider-hosted/tokenized collection minimizes payment-data scope.
- [ ] Secrets use approved storage, rotation, restricted access, and non-production separation.
- [ ] Logs/events/support views exclude sensitive instrument/authentication data.
- [ ] Admin roles separate view, retry, cancel, refund, approve, export, and configure permissions.
- [ ] Privileged reads/actions are audited; high-risk actions require reason/confirmation or dual approval.

## Customer and recovery experience

- [ ] Pending, action required, success, failure, cancellation, expiration, and refund messages are distinct.
- [ ] Messages provide safe next actions without exposing provider internals.
- [ ] Retry schedule distinguishes soft/hard/technical outcomes and stops after superseding success/cancel.
- [ ] Notifications are idempotent, preference-compliant, rate-capped, and retryable.
- [ ] Support can see a trustworthy linked timeline and documented manual actions.

## Release evidence

- [ ] Sandbox and production-like tests cover success, decline, action, timeout, duplicate, reorder, mismatch, refund, and provider outage.
- [ ] Load, recovery, webhook lag, and failover targets are met.
- [ ] Dashboards and alerts cover conversion, failure, recovery, refunds, duplicates, lag, and mismatch.
- [ ] Finance, Product, Engineering, QA, Security, Analytics, and Operations approve owned areas.
- [ ] Rollout and containment can stop new charges while safely processing in-flight events.
