# Review Guide

This guide helps a reviewer understand the repository quickly through the PayFlow Subscription App scenario.

## Where Should I Start?

Start with:

1. [README](../README.md) for the product context and repository map.
2. [MVP scope](mvp_scope.md) for what PayFlow includes, excludes, and trades off.
3. [Project overview](project_overview.md) for how the artifacts connect.
4. [Known limitations](known_limitations.md) for simplified areas.
5. [Subscription service case](../cases/subscription_service_case.md) for an end-to-end example.
6. [Payment integration case](../cases/payment_integration_case.md) for webhook and provider logic.
7. [Artifact map](artifact_map.md) for artifact-by-artifact navigation.

## Which Files Show Requirements Skills?

- [BRD template](../requirements/brd_template.md)
- [FRD template](../requirements/frd_template.md)
- [Non-functional requirements](../requirements/non_functional_requirements.md)
- [Stakeholder questions](../requirements/stakeholder_questions.md)
- [MVP scope](mvp_scope.md)

These files show scope, assumptions, functional behavior, quality attributes, and delivery boundaries.

## Which Files Show Discovery and Open Questions?

- [Open questions overview](../open-questions/README.md)
- [Payment integration questions](../open-questions/payment_integration_questions.md)
- [Subscription logic questions](../open-questions/subscription_logic_questions.md)
- [Admin dashboard questions](../open-questions/admin_dashboard_questions.md)
- [Analytics questions](../open-questions/analytics_questions.md)

These files show how unclear PayFlow decisions can be surfaced before requirements become implementation work.

## Which Files Show Business Rules Thinking?

- [Payment business rules](../business-rules/payment_business_rules.md)
- [Subscription business rules](../business-rules/subscription_business_rules.md)
- [Refund business rules](../business-rules/refund_business_rules.md)
- [Admin access rules](../business-rules/admin_access_rules.md)

These files capture decisions that must stay consistent across screens, APIs, webhooks, jobs, analytics, and support workflows.

## Which Files Show Acceptance Criteria?

- [Payment acceptance criteria](../acceptance-criteria/payment_acceptance_criteria.md)
- [Subscription acceptance criteria](../acceptance-criteria/subscription_acceptance_criteria.md)
- [Refund acceptance criteria](../acceptance-criteria/refund_acceptance_criteria.md)
- [Admin dashboard acceptance criteria](../acceptance-criteria/admin_dashboard_acceptance_criteria.md)

These files translate PayFlow behavior into Given / When / Then validation conditions for development and QA.

## Which Files Show API and Integration Thinking?

- [Payment provider integration](../api-docs/payment_provider_integration.md)
- [Webhook requirements](../api-docs/webhook_requirements.md)
- [API error handling](../api-docs/api_error_handling.md)
- [Sample API contract](../api-docs/sample_api_contract.md)
- [API integration checklist](../checklists/api_integration_checklist.md)

These files cover endpoint behavior, status mapping, idempotency, webhook verification, retries, and reconciliation.

## Which Files Show Fintech Process Logic?

- [Payment flow](../process-flows/payment_flow.md)
- [Subscription lifecycle](../process-flows/subscription_lifecycle.md)
- [Refund flow](../process-flows/refund_flow.md)
- [Failed payment flow](../process-flows/failed_payment_flow.md)
- [Payment system checklist](../checklists/payment_system_checklist.md)

These files show how PayFlow handles access, payment state, retries, refunds, and support visibility.

## Which Files Show Analytics and Dashboard Thinking?

- [Product metrics](../analytics/product_metrics.md)
- [Dashboard requirements](../analytics/dashboard_requirements.md)
- [Analytics questions](../open-questions/analytics_questions.md)
- [Admin dashboard case](../cases/admin_dashboard_case.md)
- [SQL queries](../analytics/sql_queries/)

These files connect product behavior to MRR, churn, conversion, retention, failed payment, and refund metrics.

## Which Files Show Backlog and Prioritization Skills?

- [MVP backlog](../backlog/mvp_backlog.md)
- [RICE prioritization](../backlog/rice_prioritization.md)
- [Release plan](../backlog/release_plan.md)

These files show how PayFlow work can be scoped, compared, sequenced, and prepared for delivery.
