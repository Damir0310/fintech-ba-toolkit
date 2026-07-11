# Contributing

Thank you for considering an improvement to Fintech BA Toolkit. The goal is to keep the repository practical, concise, and useful for people documenting fintech-style products, payment systems, subscriptions, admin workflows, and product analytics.

## Contribution Principles

- Add practical examples, not abstract theory.
- Keep documents short enough to review but detailed enough to be useful.
- Use clear professional English.
- Prefer specific business rules, statuses, edge cases, and acceptance criteria.
- Keep examples generic: digital subscription products, fintech products, payment products, or SaaS services.
- Avoid content unrelated to practical fintech, payment, subscription, SaaS, analytics, or business analysis documentation.

## How to Add a New BA Template

1. Place the file in the most relevant folder, usually [requirements](requirements/) or [checklists](checklists/).
2. Start with the template purpose and when to use it.
3. Include practical sections with short guidance for each section.
4. Add a small fintech, payment, subscription, or SaaS example where it helps.
5. Link related artifacts, such as user stories, process flows, API requirements, or metrics.

## How to Add User Stories

Use this structure:

- User story
- Business value
- Acceptance criteria
- Edge cases
- Notes for developers / QA

Write user stories in this format:

```text
As a [user or stakeholder],
I want [capability],
so that [business or user outcome].
```

Keep each story focused on one behavior. If a story needs many unrelated acceptance criteria, split it into smaller stories.

## How to Document Acceptance Criteria

Use Given/When/Then format for testable behavior:

```text
Given [initial context],
When [action or event],
Then [expected outcome].
```

Good acceptance criteria should define:

- Preconditions
- Triggering action or event
- Expected system behavior
- User-visible result
- Relevant status changes
- Error or edge-case handling

## How to Add a Process Flow

1. Name the process and state its business purpose.
2. Define the actors and systems involved.
3. List the main flow as numbered steps.
4. Add alternative or failure paths.
5. Include status changes and important business rules.
6. Use a simple Mermaid diagram only when it improves clarity.

Keep diagrams readable. A short clear flow is better than a large diagram that tries to show every exception.

## How to Add an API Requirement

Include the following where relevant:

- Endpoint and method
- Business purpose
- Authentication and authorization assumptions
- Request body example
- Response body example
- Status codes and error codes
- Idempotency rules
- Retry behavior
- Logging and audit requirements
- Security notes

For webhooks, also document event types, signature verification, duplicate handling, ordering assumptions, and retry policy.

## How to Add a Case Study

Use this structure:

- Business context
- Business goals
- Users / stakeholders
- Scope
- Out of scope
- Key requirements
- Key metrics
- Risks
- Expected result

Keep the case realistic and compact. It should show how requirements, process logic, API behavior, analytics, and operational needs connect.

## Naming Conventions

- Use lowercase file names.
- Use underscores for multi-word file names, for example `payment_status_mapping.md`.
- Use descriptive names that explain the artifact purpose.
- Keep folder names consistent with the existing structure.
- Prefer Markdown for documentation and PostgreSQL syntax for SQL examples.

## Writing Style Rules

- Write in direct, professional English.
- Use active voice where possible.
- Avoid buzzwords without practical detail.
- Avoid filler sections and empty placeholders.
- Prefer concrete examples over generic statements.
- Keep headings consistent and easy to scan.
- Link related files when it helps navigation.

## Review Checklist Before Submitting

- The file contains useful content, not a placeholder.
- Links point to existing files or folders.
- Examples are generic and professional.
- Acceptance criteria are testable.
- API examples include error and edge-case behavior where relevant.
- Metrics include definition, formula, business meaning, and interpretation where relevant.
- The content stays focused on practical product documentation and avoids unrelated personal or sensitive topics.
