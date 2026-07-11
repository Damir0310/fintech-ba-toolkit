# Project Overview

Fintech BA Toolkit is a practical open knowledge project built around **PayFlow Subscription App**, a fictional fintech-style SaaS product.

PayFlow has a free trial, monthly paid subscriptions, hosted payment checkout, provider webhooks, refunds, an admin dashboard, and product analytics. The repository shows how a Business Analyst can document those pieces without treating them as disconnected templates.

## Why It Exists

Subscription and payment products often break in small details: a webhook arrives late, a duplicate event extends access twice, a refund is counted as revenue, or an admin action changes access without an audit trail. This toolkit turns those details into reviewable artifacts.

## Product Problems Covered

- Trial eligibility and expiration.
- Paid subscription activation after verified payment.
- Renewal failure, grace period, cancellation, and expired access.
- Payment status mapping, duplicate events, provider timeouts, and reconciliation.
- Refund handling and revenue impact.
- Admin visibility into users, payments, subscriptions, failed payments, and refunds.
- Product analytics for MRR, churn, conversion, retention, failed payments, and refunds.

## BA Artifacts Included

- BRD and FRD templates.
- Open questions for unresolved decisions.
- Business rules for payments, subscriptions, refunds, and admin access.
- User stories and Given / When / Then acceptance criteria.
- Process flows for payment, subscription, refund, and failed payment scenarios.
- API and webhook documentation examples.
- Product metrics, dashboard requirements, and SQL examples.
- MVP scope, backlog, prioritization, release plan, and review checklists.
- Mini-cases for subscription service, payment integration, and admin dashboard work.
- Known limitations for simplified provider, compliance, accounting, and tax logic.

## How the Toolkit Can Be Used

A practical path through the repository:

1. Read the [MVP scope](mvp_scope.md) to understand what PayFlow includes and excludes.
2. Use [open questions](../open-questions/) to surface unclear product and technical decisions.
3. Capture goals and scope in the BRD.
4. Define stable product decisions in [business rules](../business-rules/).
5. Specify behavior in the FRD and user stories.
6. Convert behavior into [acceptance criteria](../acceptance-criteria/) for development and QA.
7. Model key flows in [process flows](../process-flows/).
8. Define integration behavior in [API docs](../api-docs/).
9. Connect behavior to [analytics](../analytics/) and SQL validation.
10. Check [known limitations](known_limitations.md) before treating examples as reusable in a real project.

## Skills Demonstrated

- Clarifying unclear decisions before implementation.
- Separating assumptions, business rules, functional behavior, and validation criteria.
- Documenting payment and subscription state changes.
- Handling duplicate and delayed provider events.
- Connecting refunds and access rules to revenue metrics.
- Defining admin permissions, support visibility, and audit requirements.
- Keeping MVP scope honest through explicit trade-offs and exclusions.

## How the Artifacts Connect

- Open questions expose what still needs a decision.
- Business rules define decisions that must stay consistent across UI, API, jobs, webhooks, and reports.
- Functional requirements describe expected behavior.
- Acceptance criteria make behavior testable.
- Process flows show sequence and state transitions.
- API and webhook docs define system integration boundaries.
- Analytics docs explain how product behavior becomes metrics.
- Scope and limitations keep the examples realistic.
