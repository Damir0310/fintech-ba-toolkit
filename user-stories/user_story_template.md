# User Story Template

## [US-000] Short outcome-focused title

### User story

As a **[specific actor]**, I want **[capability]**, so that **[observable benefit]**.

Avoid using “the system” as the actor. Split stories when actors, outcomes, or release decisions differ.

### Business value

- Problem addressed:
- Expected outcome / metric:
- Related business requirement:
- Priority and reason:

### Acceptance criteria

#### Scenario: Happy path

- **Given** [known starting state]
- **When** [one action or event]
- **Then** [observable outcome]
- **And** [additional outcome only when needed]

#### Scenario: Important alternate path

- **Given** ...
- **When** ...
- **Then** ...

Criteria should describe behavior, not implementation. Include permissions, state changes, money/currency, timing, notifications, audit events, and analytics events when relevant.

### Edge cases

- Duplicate request or event
- Timeout or delayed response
- Out-of-order event
- Boundary dates and timezone behavior
- Invalid state transition
- Concurrent update
- Partial completion or external dependency failure

### Notes for developers / QA

- **Dependencies:** APIs, provider configuration, feature flags
- **Data:** required records, constraints, retention
- **Observability:** logs, metrics, correlation ID, alerts
- **Security:** authorization, sensitive-data handling, abuse controls
- **Test data:** deterministic provider responses and clock control
- **Out of scope:** explicit exclusions

### Definition of ready

- Business rule and source are identified.
- Acceptance criteria cover success and material failures.
- UX/API contract and data impacts are understood.
- Dependencies, analytics, security, and open questions have owners.

### Traceability

| Link type | Reference |
|---|---|
| Business requirement | BR-XX |
| Process flow | `../process-flows/...` |
| API requirement | `../api-docs/...` |
| Test cases | QA-XX |
| Metric/event | Metric name / event name |
