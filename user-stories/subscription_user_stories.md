# Subscription User Stories

## [SUB-01] Register an account

### User story

As a new user, I want to register and verify my account, so that I can use subscription features securely.

### Business value

Creates a reliable customer identity for eligibility, communication, entitlement, and analytics.

### Acceptance criteria

#### Scenario: Valid registration

- **Given** an email not associated with an existing account
- **When** the user submits valid registration data and required consent
- **Then** an account is created in `pending_verification`
- **And** a single-use, time-limited verification message is sent

#### Scenario: Verification succeeds

- **Given** an unused verification token that has not expired
- **When** the user follows the verification action
- **Then** the account becomes `verified`
- **And** a registration completion event is recorded once

### Edge cases

- Email differs only by normalization/case rules
- Verification link expired or already used
- Repeated registration request
- Notification service temporarily unavailable
- Required consent version changes

### Notes for developers / QA

Do not reveal whether arbitrary accounts exist in password recovery. Rate-limit abuse-prone endpoints and retain consent version/timestamp.

## [SUB-02] Activate a free trial

### User story

As an eligible verified user, I want to start a free trial, so that I can evaluate the product before paying.

### Business value

Reduces adoption friction and creates a measurable conversion funnel.

### Acceptance criteria

#### Scenario: Eligible trial activation

- **Given** a verified user who has not consumed a trial and an available trial-enabled plan
- **When** the user activates the trial
- **Then** one `trialing` subscription is created with UTC start and end timestamps
- **And** access is granted until the exclusive trial end
- **And** `trial_started` is emitted once

#### Scenario: User is ineligible

- **Given** a user who already consumed the allowed trial
- **When** the user attempts activation
- **Then** no trial subscription is created
- **And** the product offers available paid options with a stable `TRIAL_NOT_ELIGIBLE` result

### Edge cases

- Two simultaneous activation requests
- Plan disabled after page load
- Trial end crosses a daylight-saving change
- Existing paid subscription
- Campaign-specific trial duration

### Notes for developers / QA

Enforce eligibility transactionally and define trial intervals as `[started_at, ends_at)` in UTC. Use a controllable clock for boundary tests.

## [SUB-03] Handle subscription expiration

### User story

As a subscriber, I want clear notice when my subscription expires, so that I understand the access change and available renewal options.

### Business value

Applies entitlement consistently and supports respectful recovery without hidden access states.

### Acceptance criteria

#### Scenario: Paid period ends without renewal

- **Given** a canceled-at-period-end subscription whose `current_period_end` has passed
- **When** the expiration job evaluates the subscription
- **Then** status becomes `expired`
- **And** paid entitlement is removed once
- **And** an expiration notification and analytics event are queued

#### Scenario: Successful renewal races with expiration

- **Given** expiration evaluation and a verified renewal event occur concurrently
- **When** the success event proves the next period is paid
- **Then** the subscription remains or becomes `active`
- **And** access is not removed

### Edge cases

- Delayed renewal webhook
- Grace period still active
- Manual complimentary extension
- Notification failure
- Repeated expiration job

### Notes for developers / QA

State changes must be idempotent and lock/version the record during concurrent updates. Define whether late success restores access automatically.

## [SUB-04] View subscription status in admin

### User story

As an authorized support administrator, I want to view a user's subscription and linked payment history, so that I can answer questions using reliable evidence.

### Business value

Shortens support handling time and reduces risky direct database investigation.

### Acceptance criteria

#### Scenario: View linked lifecycle

- **Given** an administrator with `subscription:read` permission
- **When** they search by an allowed user, subscription, payment, or provider reference
- **Then** the dashboard shows current status, important dates, plan, masked identifiers, payment attempts, refunds, and status history
- **And** the privileged view is audited with actor and correlation ID

#### Scenario: Unauthorized access

- **Given** an authenticated administrator without the required permission
- **When** they request subscription details
- **Then** access is denied without leaking record existence
- **And** the denied action is security-logged

### Edge cases

- Multiple subscriptions for one user
- Event data is temporarily delayed
- Record was deleted/anonymized under policy
- Provider reference is not yet reconciled
- Large payment history requires pagination

### Notes for developers / QA

Use least privilege, field masking, pagination, and explicit freshness indicators. Admin views should not silently mutate or trigger provider calls.
