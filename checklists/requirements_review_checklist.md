# Requirements Review Checklist

## Clarity and value

- [ ] Each requirement has a unique ID and one observable behavior/outcome.
- [ ] The problem, actor, business value, and source are clear.
- [ ] Terms match the approved glossary; ambiguous adjectives have measures.
- [ ] Requirements avoid unnecessary design while stating real constraints.
- [ ] Priorities and rationale are explicit.

## Completeness and consistency

- [ ] Preconditions, trigger, main flow, alternate paths, and postconditions exist.
- [ ] State definitions and allowed/forbidden transitions agree across artifacts.
- [ ] Scope and exclusions agree with backlog, flows, and API contract.
- [ ] Money includes amount representation, currency, rounding, and pricing source.
- [ ] Time includes timezone, interval boundary, effective date, and scheduling rules.
- [ ] Duplicate, concurrency, timeout, out-of-order, and partial-failure behavior is covered.

## Testability

- [ ] Acceptance criteria use establishable Given states and observable Then results.
- [ ] Success, validation, authorization, dependency failure, and recovery are testable.
- [ ] Performance, availability, data quality, and audit thresholds are numeric.
- [ ] Required test data, clocks, provider stubs, and environments are available.
- [ ] Each requirement traces to tests and release evidence.

## Data, APIs, and analytics

- [ ] Entities, field constraints, ownership, lifecycle, retention, and migration are known.
- [ ] API schemas, versions, errors, idempotency, pagination, and compatibility are defined.
- [ ] Events specify name, timing, uniqueness, required properties, and privacy.
- [ ] Metrics state definition, denominator, window, exclusions, dimensions, and source.
- [ ] Reporting freshness and late/corrected data behavior are defined.

## Security and operations

- [ ] Authentication, object/role authorization, least privilege, and separation of duties are addressed.
- [ ] Sensitive values are classified, masked, encrypted, and excluded from logs appropriately.
- [ ] Audit events identify actor, target, action, timestamp, reason, and correlation.
- [ ] Monitoring, thresholds, runbooks, support actions, reconciliation, and escalation are included.
- [ ] Rollout, feature flags, migration, rollback/containment, and ownership are clear.

## Approval

- [ ] Open questions are visible with owner/date; assumptions are not disguised as decisions.
- [ ] Conflicts have recorded outcomes and decision owners.
- [ ] Product, engineering, QA, security, data, operations, and finance reviewed owned sections.
- [ ] Approval version/date is recorded and subsequent changes are controlled.
