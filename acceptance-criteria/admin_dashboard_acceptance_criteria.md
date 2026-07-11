# Admin Dashboard Acceptance Criteria

These examples define validation conditions for admin dashboard behavior in a fintech-style product with users, payments, subscriptions, refunds, and role-based access control.

## View Users

**Scenario:** Authorized admin views user list.

```gherkin
Given an admin user has permission to view users
When the admin opens the users page
Then the dashboard displays a paginated list of users
And each row shows user ID, account status, subscription status, and creation date
And sensitive fields are hidden or masked according to access rules
```

**Additional validation:**

- Search and pagination work together.
- Users without subscriptions are still visible if they match the filter.
- Unauthorized users cannot access the users page through direct URL or API call.

## View Payments

**Scenario:** Authorized admin views payment details.

```gherkin
Given an admin user has permission to view payments
When the admin opens a payment detail page
Then the dashboard shows payment ID, user ID, amount, currency, status, provider reference, and created date
And refund status is shown when applicable
And sensitive payment credentials are not displayed
```

**Additional validation:**

- Payment provider references are available for support and reconciliation.
- Payment status history is visible if the role allows it.
- Exported payment data follows the same visibility rules as the screen.

## Filter Subscriptions

**Scenario:** Admin filters subscriptions by status.

```gherkin
Given an admin user has permission to view subscriptions
And subscriptions exist with statuses "trialing", "active", "past_due", "canceled", and "expired"
When the admin filters the subscription list by status
Then only subscriptions matching the selected status are displayed
And the result count updates to match the filtered data
And the selected filter remains visible on the page
```

**Additional validation:**

- Multiple filters can be combined only if supported by dashboard requirements.
- Empty results display a clear message.
- Filtered results are consistent with exported data if export is available.

## See Failed Payments

**Scenario:** Admin reviews failed payment list.

```gherkin
Given an admin user has permission to view payment operations data
When the admin opens the failed payments view
Then the dashboard displays failed payment attempts
And each row shows user ID, payment ID, amount, failure reason if available, and failure date
And the admin can open the related user or subscription record
```

**Additional validation:**

- Failed payments are not mixed with canceled or refunded payments unless explicitly filtered.
- Retry status is visible when the payment belongs to a renewal flow.
- Failed payment totals match analytics definitions.

## See Refunds

**Scenario:** Admin views refund records.

```gherkin
Given an admin user has permission to view refunds
When the admin opens the refunds page
Then the dashboard displays refund records with refund ID, payment ID, amount, status, reason, and created date
And full, partial, rejected, and pending refunds are distinguishable
And the related payment remains accessible from the refund record
```

**Additional validation:**

- Refund visibility follows role permissions.
- Rejected refunds show provider reason when available.
- Duplicate webhook processing does not create duplicate refund rows.

## Manually Extend Access If Allowed

**Scenario:** Authorized admin manually extends subscription access.

```gherkin
Given an admin user has permission to extend subscription access
And the target subscription is eligible for manual extension
When the admin enters an extension duration and reason
Then the system shows the current access end date and proposed new end date
And the admin can confirm the change
And the subscription access end date is updated
And an audit log entry is created
```

**Additional validation:**

- The system rejects extensions that exceed the configured maximum duration.
- A reason is required before confirmation.
- Read-only admins cannot see or submit the extension action.
- The old and new access dates are available for support review.

## Role-Based Access Control

**Scenario:** Admin access is limited by role.

```gherkin
Given an admin user has a defined role and permission set
When the admin opens the dashboard or calls an admin API
Then the system allows only actions included in the permission set
And restricted actions are hidden, disabled, or rejected
And unauthorized attempts are logged according to audit rules
```

**Additional validation:**

- Backend permission checks are enforced even if a UI control is hidden.
- Role changes take effect according to the configured session policy.
- Read-only users cannot change users, subscriptions, payments, refunds, or dashboard configuration.
