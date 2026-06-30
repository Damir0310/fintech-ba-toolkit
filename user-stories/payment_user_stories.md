# Payment User Stories

## [PAY-01] Pay for a subscription

### User story

As a customer, I want to pay for my selected plan through a secure payment flow, so that I can receive paid access.

### Business value

Converts purchase intent into recurring revenue while keeping payment details within the provider's controlled interface.

### Acceptance criteria

#### Scenario: Payment is created

- **Given** a verified customer, an available plan, and no equivalent payment already in progress
- **When** the customer confirms purchase
- **Then** one internal payment is created with amount, currency, plan, customer, and `pending` status
- **And** the provider is called with the same business reference and idempotency key
- **And** the customer receives the provider's next-action details

#### Scenario: Customer repeats the request

- **Given** a payment request was accepted with an idempotency key
- **When** the same customer repeats an equivalent request with that key
- **Then** the original payment result is returned
- **And** no additional provider payment is created

### Edge cases

- Plan price changes between selection and confirmation
- Unsupported currency or method
- Provider timeout after accepting the request
- Existing active subscription for the same plan
- Same idempotency key sent with different payload

### Notes for developers / QA

Store amounts in minor units; validate price server-side; never log payment credentials. Test retries after connection loss and require a stable correlation ID across internal/provider calls.

## [PAY-02] Receive successful payment confirmation

### User story

As a customer, I want the product to confirm my successful payment promptly, so that I know access is active and have a reliable receipt reference.

### Business value

Reduces uncertainty and support contacts while ensuring access follows an authoritative financial event.

### Acceptance criteria

#### Scenario: Verified success webhook

- **Given** a `pending` payment and a matching subscription
- **When** a correctly signed, fresh `payment.succeeded` webhook arrives
- **Then** the event is recorded exactly once
- **And** the payment becomes `succeeded`
- **And** the subscription becomes `active` with the correct paid-through date
- **And** confirmation notification and analytics events are queued after commit

#### Scenario: Success arrives before browser redirect

- **Given** the provider has completed payment but the customer has not returned
- **When** the verified webhook is processed
- **Then** access is activated without depending on the redirect
- **And** a later redirect shows the current successful state

### Edge cases

- Duplicate success event
- Unknown payment reference
- Amount or currency mismatch
- Success received after a terminal refund/cancel state
- Database update succeeds but notification delivery fails

### Notes for developers / QA

The webhook is authoritative. Update payment and subscription atomically, alert on financial mismatches, and make notification delivery independently retryable.

## [PAY-03] Understand a failed payment

### User story

As a customer, I want a clear failed-payment result and a safe next action, so that I can complete my subscription without accidental duplicate charges.

### Business value

Improves payment recovery while reducing repeated attempts, confusion, and avoidable support work.

### Acceptance criteria

#### Scenario: Terminal decline

- **Given** a payment is `pending`
- **When** a verified failure event with a terminal decline is processed
- **Then** the payment becomes `failed` with a normalized safe reason category
- **And** paid access is not activated
- **And** the customer sees an actionable message without sensitive provider detail

#### Scenario: Additional action is required

- **Given** the provider requires customer authentication
- **When** the backend receives `requires_action`
- **Then** the payment is not marked failed
- **And** the customer receives instructions to continue the same payment attempt

### Edge cases

- Failure after a success event
- Unknown provider error code
- Temporary provider outage
- Multiple attempts for one subscription period
- Retry after the plan becomes unavailable

### Notes for developers / QA

Separate terminal failure, temporary technical failure, and customer action required. Measure failures by attempt and by affected customer; test the recovery path, not only the error screen.

## [PAY-04] Request a refund

### User story

As a customer, I want to request an eligible refund, so that my payment can be reviewed and returned according to a transparent policy.

### Business value

Provides consistent customer treatment and an auditable operational process.

### Acceptance criteria

#### Scenario: Eligible request

- **Given** a succeeded payment with refundable balance and a customer within policy
- **When** the customer submits an amount/reason or requests a full refund
- **Then** one refund case is created with `requested` status
- **And** the customer receives a reference and expected review timeline

#### Scenario: Refund is approved and completed

- **Given** an authorized administrator approves an eligible case
- **When** the provider confirms the refund
- **Then** the refunded amount is recorded against the payment
- **And** the payment becomes `partially_refunded` or `refunded`
- **And** the policy-defined subscription access change and notification occur

### Edge cases

- Refund amount exceeds remaining refundable balance
- Duplicate request for the same reason/payment
- Provider rejects or leaves refund pending
- Payment already disputed
- Currency has no fractional minor unit

### Notes for developers / QA

Authorization, policy outcome, amount, reason, actor, provider reference, and timestamps must be auditable. Entitlement impact must be an explicit business rule, not inferred from payment status.
