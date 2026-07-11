# Business Rules

Business rules define the decisions, constraints, and conditions that control how a product behaves. In fintech-style products, business rules are especially important because payment access, subscription state, refunds, revenue reporting, admin permissions, and audit trails must stay consistent across product, engineering, analytics, support, and operations.

Good business rules help teams answer questions such as:

- When does a user receive paid access?
- Which payment events are trusted?
- What happens when the same webhook arrives twice?
- How should refunds affect revenue metrics?
- Who can manually change a subscription?
- Which actions must be recorded in an audit log?

## How to Use These Rules

Use these files during discovery, requirements writing, backlog refinement, API integration design, QA planning, and operational readiness review. Each rule is written in a practical format:

- Rule ID
- Rule name
- Description
- Business reason
- Example
- Edge cases
- Notes for developers / QA

## Files in This Section

| File | Purpose |
|---|---|
| [Payment business rules](payment_business_rules.md) | Rules for payment confirmation, activation, duplicate webhooks, failed payments, revenue exclusion, and trusted provider events |
| [Subscription business rules](subscription_business_rules.md) | Rules for trials, paid access, expiration, grace periods, and cancellation behavior |
| [Refund business rules](refund_business_rules.md) | Rules for full refunds, partial refunds, duplicate payment refunds, rejected refunds, and internal status recovery |
| [Admin access rules](admin_access_rules.md) | Rules for admin roles, read-only access, payment visibility, manual extensions, audit logs, and restricted actions |

## Review Guidance

When reviewing business rules, check that each rule is:

- Clear enough for business stakeholders to approve
- Specific enough for developers to implement
- Testable enough for QA to validate
- Connected to product metrics where reporting is affected
- Safe enough for payment, subscription, and admin operations

Business rules should not duplicate every functional requirement. They should capture the product decisions that must remain true across screens, APIs, background jobs, webhooks, analytics, and support workflows.
