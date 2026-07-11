# Review Guide

This guide helps a reviewer understand the repository quickly without opening every file.

## Where Should I Start?

Start with:

1. [README](../README.md) for the project purpose and structure.
2. [Project overview](project_overview.md) for the toolkit logic.
3. [Open questions](../open-questions/) for unresolved decisions to clarify before implementation.
4. [Business rules](../business-rules/) for the core product decisions.
5. [Acceptance criteria](../acceptance-criteria/) for QA-ready validation examples.
6. [Subscription service case](../cases/subscription_service_case.md) for an end-to-end product example.
7. [Artifact map](artifact_map.md) to see how the documents fit together.

## Which Files Show Requirements Skills?

- [BRD template](../requirements/brd_template.md)
- [FRD template](../requirements/frd_template.md)
- [Non-functional requirements](../requirements/non_functional_requirements.md)
- [Stakeholder questions](../requirements/stakeholder_questions.md)
- [Glossary template](../requirements/glossary_template.md)

These files show how business goals, scope, assumptions, rules, functional behavior, quality attributes, and terminology can be documented in a structured way.

## Which Files Show Discovery and Open Questions?

- [Open questions overview](../open-questions/README.md)
- [Payment integration questions](../open-questions/payment_integration_questions.md)
- [Subscription logic questions](../open-questions/subscription_logic_questions.md)
- [Admin dashboard questions](../open-questions/admin_dashboard_questions.md)
- [Analytics questions](../open-questions/analytics_questions.md)
- [Stakeholder questions](../requirements/stakeholder_questions.md)

These files show how unclear product, business, analytics, and technical decisions can be surfaced before requirements become implementation work.

## Which Files Show Business Rules Thinking?

- [Business rules overview](../business-rules/README.md)
- [Payment business rules](../business-rules/payment_business_rules.md)
- [Subscription business rules](../business-rules/subscription_business_rules.md)
- [Refund business rules](../business-rules/refund_business_rules.md)
- [Admin access rules](../business-rules/admin_access_rules.md)

These files show how stable product decisions can be documented separately from UI behavior, API details, and implementation tasks. They cover activation, duplicate webhooks, failed payments, refunds, grace periods, cancellation, admin permissions, and auditability.

## Which Files Show User Stories and Acceptance Criteria?

- [User story template](../user-stories/user_story_template.md)
- [Payment user stories](../user-stories/payment_user_stories.md)
- [Subscription user stories](../user-stories/subscription_user_stories.md)
- [Acceptance criteria examples](../user-stories/acceptance_criteria_examples.md)
- [Acceptance criteria section](../acceptance-criteria/)

These files show user-centered behavior, business value, Given/When/Then criteria, edge cases, and notes for developers and QA.

## Which Files Show Detailed Acceptance Criteria?

- [Acceptance criteria overview](../acceptance-criteria/README.md)
- [Payment acceptance criteria](../acceptance-criteria/payment_acceptance_criteria.md)
- [Subscription acceptance criteria](../acceptance-criteria/subscription_acceptance_criteria.md)
- [Refund acceptance criteria](../acceptance-criteria/refund_acceptance_criteria.md)
- [Admin dashboard acceptance criteria](../acceptance-criteria/admin_dashboard_acceptance_criteria.md)

These files show how requirements become clear validation conditions for development and QA across payment, subscription, refund, and admin dashboard scenarios.

## Which Files Show API and Integration Thinking?

- [Payment provider integration](../api-docs/payment_provider_integration.md)
- [Payment integration questions](../open-questions/payment_integration_questions.md)
- [Webhook requirements](../api-docs/webhook_requirements.md)
- [API error handling](../api-docs/api_error_handling.md)
- [Sample API contract](../api-docs/sample_api_contract.md)
- [API integration checklist](../checklists/api_integration_checklist.md)

These files cover endpoint examples, request and response structures, status mapping, idempotency, retry logic, webhook verification, and operational reliability.

## Which Files Show Fintech Process Logic?

- [Payment flow](../process-flows/payment_flow.md)
- [Payment business rules](../business-rules/payment_business_rules.md)
- [Payment acceptance criteria](../acceptance-criteria/payment_acceptance_criteria.md)
- [Subscription lifecycle](../process-flows/subscription_lifecycle.md)
- [Subscription business rules](../business-rules/subscription_business_rules.md)
- [Subscription acceptance criteria](../acceptance-criteria/subscription_acceptance_criteria.md)
- [Refund flow](../process-flows/refund_flow.md)
- [Refund business rules](../business-rules/refund_business_rules.md)
- [Refund acceptance criteria](../acceptance-criteria/refund_acceptance_criteria.md)
- [Failed payment flow](../process-flows/failed_payment_flow.md)
- [Payment system checklist](../checklists/payment_system_checklist.md)

These files show how money movement, subscription state, retries, refunds, notifications, and support operations can be described clearly.

## Which Files Show Analytics and Dashboard Thinking?

- [Product metrics](../analytics/product_metrics.md)
- [Analytics questions](../open-questions/analytics_questions.md)
- [Dashboard requirements](../analytics/dashboard_requirements.md)
- [SQL queries](../analytics/sql_queries/)
- [Admin dashboard case](../cases/admin_dashboard_case.md)

These files connect product behavior to measurable outcomes such as MRR, ARPU, LTV, churn, retention, trial-to-paid conversion, refund rate, and failed payment rate.

## Which Files Show Backlog and Prioritization Skills?

- [MVP backlog](../backlog/mvp_backlog.md)
- [RICE prioritization](../backlog/rice_prioritization.md)
- [Release plan](../backlog/release_plan.md)

These files show how features can be scoped, compared, sequenced, and prepared for delivery without losing the connection to business value and operational readiness.
