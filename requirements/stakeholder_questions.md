# Stakeholder Discovery Questions

Use these questions selectively in discovery sessions or workshops. Capture each answer as a decision, assumption, follow-up, or unresolved risk with an owner and date.

## Product problem and outcome

- What user problem and business outcome should change?
- What evidence shows the problem is material, and what is the baseline?
- Which behavior or metric would prove the release worked?
- What is the smallest complete customer journey worth releasing?
- Which customer groups, plans, markets, and channels are included first?

## Registration and identity

- What makes an account unique, and when is identity verified?
- Can a person hold multiple accounts or subscriptions?
- What consent and communication preferences must be captured?
- What happens when registration is incomplete, duplicated, or suspected to be automated abuse?
- Which data may support staff view or edit?

## Trial and eligibility

- Who is eligible for a trial, for how long, and from which timestamp?
- Is a payment method required before trial activation?
- Can a trial be paused, extended, repeated, or transferred?
- What reminders are sent before trial end?
- What happens at trial end when payment is missing, pending, or unsuccessful?

## Pricing and subscriptions

- Which plans, billing periods, currencies, taxes, discounts, and effective dates apply?
- Does cancellation take effect immediately or at period end?
- Are upgrades or downgrades prorated, deferred, or out of scope?
- Is there a grace period after renewal failure, and what access remains?
- Which system is authoritative for entitlement and subscription status?

## Payments

- Which methods and provider capabilities are supported?
- Is payment authorized then captured, or captured immediately?
- Which provider status makes access safe to activate?
- What customer action is needed for additional authentication?
- What retry behavior is allowed after timeout or decline?
- How are duplicate clicks, provider callbacks, and out-of-order events handled?
- Which amounts are gross, tax, fee, discount, and net, and where are they stored?

## Refunds and disputes

- Who may request and approve a refund, and within what policy window?
- Are partial refunds supported? How is the remaining refundable amount calculated?
- Does a refund revoke access, shorten a period, or leave entitlement unchanged?
- What evidence, reason codes, and audit fields are mandatory?
- How are provider rejection, cancellation, and asynchronous completion communicated?
- Are disputes/chargebacks in scope, and who owns them operationally?

## Integration and failure handling

- What APIs, events, rate limits, timeouts, and availability commitments exist?
- How are credentials rotated and secrets stored?
- How are webhook signatures, timestamps, duplicates, and replays validated?
- What is the maximum acceptable delay between provider outcome and product state?
- What reconciliation process detects missing or conflicting events?
- What manual recovery tools are permitted when automation fails?

## Data, analytics, and reporting

- What is the canonical source for users, subscriptions, payments, and events?
- How exactly are MRR, churn, conversion, retention, failure, and refund rate defined?
- Which timezone, currency conversion method, and late-arriving-data policy apply?
- Which dimensions are safe and useful for segmentation?
- How fresh must each dashboard be, and who can access row-level data?
- How will metric logic be tested and changes communicated?

## Operations, support, and controls

- Which customer questions occur most often, and what evidence resolves them?
- Which admin roles can view data, refund, cancel, retry, or annotate?
- Which actions require dual approval or a reason?
- What must be recorded in an audit log?
- What alerts, runbooks, escalation paths, and service objectives are needed?
- What is the rollback or containment plan for incorrect charging or access?

## Closing the discovery cycle

- Which decisions remain open, who owns them, and when are they due?
- Which assumptions need validation through prototype, data analysis, or provider test?
- Which dependencies could block the release?
- Who approves scope, business rules, security, analytics, and operational readiness?
- What would cause the team to stop, roll back, or defer launch?
