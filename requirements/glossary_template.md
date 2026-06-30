# Product and Payment Glossary

Use one agreed term for each concept. Record provider-specific differences rather than silently treating them as synonyms.

| Term | Business definition | Example / rule | Source or owner |
|---|---|---|---|
| Active subscriber | User with at least one subscription that grants access at the observation time | A canceled-at-period-end subscription remains active until `current_period_end` | Product |
| Authorization | Provider approval to reserve or permit an amount; not necessarily captured | May expire if not captured | Payments |
| Capture | Completion of an authorized payment so funds can be settled | One-step providers may combine authorization and capture | Finance |
| Churn | Loss of an active customer or recurring subscription under an agreed metric definition | Logo churn and revenue churn are different | Analytics |
| Current period | Time interval paid for by the current recurring charge | `[period_start, period_end)` in UTC | Product |
| Failed payment | Payment attempt with a terminal unsuccessful outcome | Excludes pending and customer-action-required states | Payments |
| Grace period | Limited access period after a renewal failure | Example: 5 days; business decision required | Product |
| Idempotency key | Client-generated identifier that makes repeated equivalent requests produce one business operation | Scope by endpoint/account and retain beyond retry window | Engineering |
| MRR | Normalized monthly value of active recurring subscriptions | Excludes one-time fees and taxes unless defined otherwise | Analytics |
| Payment attempt | One request to collect a specific amount for a business purpose | Multiple attempts may relate to one invoice/subscription period | Payments |
| Refund | Return of captured funds, in full or part | Cannot exceed remaining refundable amount | Finance |
| Renewal | Creation/collection of the next subscription period | Successful renewal advances `current_period_end` | Product |
| Retention | Share of a defined cohort still meeting an activity/subscription condition later | Cohort and condition must be stated | Analytics |
| Settlement | Transfer and reporting of provider-collected funds | Timing differs by provider and currency | Finance |
| Subscription | Agreement granting access under a plan for defined periods | Has its own lifecycle independent of a payment attempt | Product |
| Trial | Time-limited access before paid service | One per eligible account by default | Product |
| Webhook | Signed server-to-server notification of a provider event | Delivery can be delayed, duplicated, or reordered | Engineering |

## Term proposal template

- **Term:**
- **Proposed definition:**
- **Included / excluded:**
- **Example:**
- **Conflicting term or source:**
- **Decision owner and date:**

## Naming rules

- Use the glossary term in requirements, UI copy, event names, API documentation, and dashboards.
- Distinguish business state from provider state; map them explicitly.
- Avoid overloaded words such as “customer,” “revenue,” or “active” without a time and population definition.
- Version metric definitions when a change would alter historical interpretation.
