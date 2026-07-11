# Admin Dashboard Questions

These questions help clarify what internal users need from an admin dashboard and how dashboard actions should be controlled.

## Roles and Permissions

- Which admin roles are required for the first release?
- What permissions belong to each role?
- Which roles are read-only?
- Which roles can view payment data, refund data, and subscription history?
- Which roles can perform manual actions?
- How should role changes take effect for users who are already signed in?

## Required Filters

- Which filters are required for users, subscriptions, payments, refunds, and failed payments?
- Should filters support date range, status, product, plan, currency, and provider?
- Should filters be saved per admin user?
- What default filters should load on each dashboard page?
- How should empty filter results be displayed?
- Should filtered data match exports exactly?

## Audit Logs

- Which admin actions must be recorded in the audit log?
- Should sensitive read actions be logged, or only write actions?
- What fields are required in each audit log record?
- Who can view audit logs?
- How long should audit logs be retained?
- What happens if an action succeeds but audit logging fails?

## Manual Actions

- Which manual actions are allowed in the admin dashboard?
- Which manual actions require confirmation before submission?
- Which manual actions require a reason code or text note?
- Should any manual actions require approval by another admin?
- How should failed manual actions be shown to the admin user?
- Which manual actions should be blocked when provider status conflicts with internal status?

## Visibility of Sensitive Data

- Which user fields are considered sensitive?
- Which payment fields should be masked or hidden?
- Should exports contain the same fields visible in the dashboard?
- Which roles can view provider references and reconciliation details?
- Should admin users see customer communication history?
- How should sensitive data access be reflected in audit logs?

## Support Workflow

- What information does support need to resolve payment and subscription issues?
- Can support users add notes to user, payment, refund, or subscription records?
- Should support notes be editable after saving?
- How should support users identify duplicate payments or failed renewals?
- Should the dashboard show recommended next actions for common issues?
- Which support actions require escalation to operations or finance?
