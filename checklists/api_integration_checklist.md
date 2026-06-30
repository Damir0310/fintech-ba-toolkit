# API Integration Checklist

## Contract and ownership

- [ ] Business purpose, data owner, client/server responsibilities, and system of record are explicit.
- [ ] Base URL, environment, authentication, versioning, and deprecation policy are documented.
- [ ] Request/response schemas include types, required fields, enums, formats, examples, and limits.
- [ ] Monetary amounts, currency, timestamps, timezone, identifiers, and null behavior are unambiguous.
- [ ] Compatibility expectations and consumer migration path are agreed.

## Behavior

- [ ] Preconditions, state transitions, validation, and authorization are defined.
- [ ] Idempotency scope, request binding, retention, and conflict response are specified.
- [ ] Pagination, filtering, sorting, and consistent snapshot behavior are documented.
- [ ] Errors use stable codes, safe messages, correlation IDs, and retryability guidance.
- [ ] Timeouts, rate limits, `Retry-After`, backoff, circuit breaking, and retry budgets are set.

## Asynchronous events

- [ ] Event types, schemas, versioning, and authoritative fields are defined.
- [ ] Signature verification uses raw bytes, timestamp tolerance, rotation, and replay protection.
- [ ] Duplicates and out-of-order delivery cannot repeat/regress business outcomes.
- [ ] Acknowledgment rules, internal retries, dead-letter handling, replay authorization, and reconciliation exist.
- [ ] Webhook lag, unknown events, verification failures, and dead letters are monitored.

## Security and privacy

- [ ] Secrets are stored/rotated appropriately and never sent to clients or normal logs.
- [ ] TLS, allow-lists where justified, payload size limits, and abuse/rate controls are applied.
- [ ] Object-level authorization and least privilege are tested.
- [ ] Sensitive data collection is minimized; masking, retention, and deletion rules are known.
- [ ] Threat model covers forged/replayed events, enumeration, injection, and dependency compromise.

## Testing and operations

- [ ] Sandbox/stub supports deterministic success, decline, action, delay, timeout, and malformed responses.
- [ ] Contract, integration, concurrency, resilience, load, and security tests pass.
- [ ] Correlation IDs connect client, backend, provider, webhook, and audit evidence.
- [ ] Dashboards/alerts/runbooks cover latency, errors, mismatches, queues, and provider availability.
- [ ] Production credentials/configuration, rollback, provider escalation, and ownership are ready.
