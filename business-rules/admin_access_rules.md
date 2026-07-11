# Admin Access Rules

These rules define how internal admin users should access and manage user, payment, subscription, refund, support, and analytics data.

## ADM-BR-001: Admin Roles and Permissions

**Rule ID:** ADM-BR-001

**Rule name:** Admin roles and permissions

**Description:** Admin capabilities must be controlled by role-based permissions that match the user’s operational responsibilities.

**Business reason:** Admin tools can expose sensitive operational data and allow actions that affect customer access, payment records, and reporting. Permissions reduce mistakes and unauthorized changes.

**Example:** A support agent can view subscription status and support notes, while an operations manager can approve manual subscription extensions.

**Edge cases:**

- User has multiple admin roles.
- Temporary access is needed for an incident.
- Admin role is changed while the user is signed in.
- Role permissions differ between production and test environments.

**Notes for developers / QA:**

- Define permissions separately from role names.
- Test role changes without requiring unsafe workarounds.
- Hide or disable unauthorized actions in the interface and API.
- Log permission changes.

## ADM-BR-002: Read-Only Access

**Rule ID:** ADM-BR-002

**Rule name:** Read-only access

**Description:** Read-only admins may view approved operational data but must not change subscriptions, payments, refunds, user status, configuration, or audit records.

**Business reason:** Many stakeholders need visibility without the ability to change customer entitlements or financial records.

**Example:** A product analyst can view subscription status, payment counts, and churn indicators but cannot extend access or issue refunds.

**Edge cases:**

- Read-only user opens a deep link to an edit page.
- Read-only user attempts an API request directly.
- Export permissions differ from screen visibility.
- A dashboard includes fields that should be hidden for read-only users.

**Notes for developers / QA:**

- Enforce read-only permissions on the backend, not only in the UI.
- Test direct API access attempts.
- Define export and download permissions explicitly.
- Show clear messages when an action is unavailable.

## ADM-BR-003: Payment Visibility

**Rule ID:** ADM-BR-003

**Rule name:** Payment visibility

**Description:** Admin users may see only the payment data required for their role, and sensitive payment details must be masked or excluded.

**Business reason:** Payment data supports support and reconciliation, but unnecessary exposure increases privacy and security risk.

**Example:** A support agent can view payment status, amount, currency, provider reference, and refund status, but cannot see full payment credentials.

**Edge cases:**

- User requests support for a failed payment.
- Payment provider stores fields not needed by the admin dashboard.
- Exported payment reports contain more fields than the screen.
- Admin user searches by provider payment ID.

**Notes for developers / QA:**

- Do not store sensitive payment credentials unless required by approved architecture.
- Mask or omit sensitive fields in UI, API responses, logs, and exports.
- Test payment visibility for each admin role.
- Keep provider references available for support and reconciliation.

## ADM-BR-004: Manual Subscription Extension

**Rule ID:** ADM-BR-004

**Rule name:** Manual subscription extension

**Description:** Manual subscription extension must be limited to authorized roles and must require a reason, duration, target subscription, and audit entry.

**Business reason:** Manual extensions can affect revenue, churn, support commitments, and customer entitlement. They should be controlled and traceable.

**Example:** An operations manager extends a subscription by seven days after a verified support issue. The system records the admin user, reason, old end date, new end date, and timestamp.

**Edge cases:**

- Extension overlaps with an active paid renewal.
- Multiple extensions are applied to the same subscription.
- Extension is requested for an expired subscription.
- Extension is mistakenly applied to the wrong product.

**Notes for developers / QA:**

- Validate maximum extension duration.
- Require a reason code or text note.
- Show old and new access dates before confirmation.
- Test audit log records and access updates.

## ADM-BR-005: Audit Log Requirements

**Rule ID:** ADM-BR-005

**Rule name:** Audit log requirements

**Description:** All admin actions that view sensitive data or change customer, payment, subscription, refund, or configuration records must be logged.

**Business reason:** Audit logs support accountability, troubleshooting, compliance support, incident review, and operational quality.

**Example:** When an admin manually extends a subscription, the audit log records the admin ID, action, entity ID, previous value, new value, reason, timestamp, and source IP where appropriate.

**Edge cases:**

- Admin action fails validation.
- Admin starts an action but cancels before saving.
- Automated reconciliation changes the same record.
- Audit storage is temporarily unavailable.

**Notes for developers / QA:**

- Define which read actions and write actions require logging.
- Protect audit logs from editing or deletion through standard admin tools.
- Test audit records for successful and failed sensitive actions.
- Ensure audit timestamps use a consistent timezone standard.

## ADM-BR-006: Restricted Actions

**Rule ID:** ADM-BR-006

**Rule name:** Restricted actions

**Description:** High-impact admin actions must require stronger controls, such as elevated permission, confirmation, reason capture, or approval workflow.

**Business reason:** Some actions can directly affect money, access, reporting, or customer trust. Extra controls reduce operational risk.

**Example:** Issuing a large refund, changing subscription dates, changing payment status, or disabling a user account requires elevated permission and an audit reason.

**Edge cases:**

- Admin tries to perform a restricted action outside working procedures.
- Action is urgent during an operational incident.
- Approval user is unavailable.
- Restricted action conflicts with provider state.

**Notes for developers / QA:**

- Define restricted actions explicitly.
- Require confirmation for irreversible or financially significant actions.
- Prevent manual payment status changes unless supported by trusted reconciliation logic.
- Test permission denial, approval flow, and audit trail behavior.
