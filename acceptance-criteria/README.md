# Acceptance Criteria

Acceptance criteria translate requirements into clear validation conditions for development and QA. They define what must be true for a feature, user story, business rule, API behavior, or process flow to be considered complete.

In fintech-style products, acceptance criteria are especially useful because payment, subscription, refund, and admin dashboard behavior often depends on exact statuses, timing, permissions, and edge cases.

## Format Used

The examples in this section use Given / When / Then format:

```text
Given [initial condition or context]
When [user action, system event, or provider event]
Then [expected result]
```

Use this format to make expected behavior testable, reviewable, and easy to connect with QA scenarios.

## Files in This Section

| File | Purpose |
|---|---|
| [Payment acceptance criteria](payment_acceptance_criteria.md) | Validation examples for successful, failed, duplicate, delayed, canceled, and refunded payment scenarios |
| [Subscription acceptance criteria](subscription_acceptance_criteria.md) | Validation examples for trials, paid activation, renewal, cancellation, grace periods, and expired access |
| [Refund acceptance criteria](refund_acceptance_criteria.md) | Validation examples for full refunds, partial refunds, duplicate payment refunds, rejected refunds, and duplicate refund webhooks |
| [Admin dashboard acceptance criteria](admin_dashboard_acceptance_criteria.md) | Validation examples for user/payment visibility, subscription filters, failed payments, refunds, manual access extension, and role-based access control |

## Writing Guidance

Good acceptance criteria should:

- Describe observable behavior.
- Include the relevant status before and after the action.
- Clarify user-visible and admin-visible outcomes.
- Cover normal flow and important edge cases.
- Avoid implementation details unless they affect validation.
- Be specific enough for QA to test and developers to implement.

Acceptance criteria should not replace requirements or business rules. They are the validation layer that confirms the product behaves as agreed.
