# Analytics Questions

These questions help clarify product analytics requirements before dashboards, reports, SQL queries, or event tracking are implemented.

## Key Metrics

- Which metrics are required for the first analytics dashboard?
- Which metrics are product health indicators, and which are operational indicators?
- Who owns the definition of each metric?
- What is the source of truth for each metric?
- Which metrics need daily, weekly, and monthly views?
- Which metrics require targets, thresholds, or alerts?

## Revenue Logic

- Should revenue be reported as gross revenue, net revenue, or both?
- When should revenue be recognized for subscription payments?
- How should taxes, provider fees, credits, and adjustments be represented?
- Should revenue be grouped by payment date, access period, or reporting period?
- How should multi-currency payments be handled if supported?
- What revenue logic should be used for dashboard totals versus financial review exports?

## Refunded Payments

- Should fully refunded payments be removed from net revenue or shown as negative adjustments?
- How should partial refunds affect revenue metrics?
- Should refunds be counted in the period of the original payment or the refund date?
- Which refund statuses should appear in analytics?
- How should rejected refunds be reported?
- How should duplicate payment refunds be distinguished from goodwill refunds or service adjustments?

## Failed Payment Reporting

- What counts as a failed payment attempt?
- Should failed retries be counted separately or grouped by billing period?
- Which failure reasons should be reported?
- Should canceled payments be included in failed payment rate?
- How should recovered failed payments be shown?
- Which failed payment metrics should be segmented by product, plan, provider, or user cohort?

## Churn Definition

- What event or status counts as churn?
- Is churn based on cancellation date, access end date, failed renewal, or expiration date?
- Should trial expiration without payment count as churn or non-conversion?
- How should reactivation affect churn metrics?
- Should voluntary churn and failed-payment churn be separated?
- What is the reporting period for churn rate?

## Trial-to-Paid Conversion Definition

- What counts as a trial start?
- What counts as trial-to-paid conversion?
- How long after trial end can a payment still count as conversion?
- Should manual extensions change the conversion window?
- Should users with refunded first payments count as converted?
- Which cohorts should be used for trial-to-paid conversion analysis?

## Dashboard Refresh Frequency

- How often should dashboard data refresh?
- Which metrics require near-real-time updates?
- Which metrics can be updated daily?
- How should the dashboard communicate delayed or incomplete data?
- What is the acceptable delay between provider event and analytics visibility?
- Who should be notified if dashboard refresh fails?

## Segmentation

- Which dimensions are required for segmentation: product, plan, country, currency, provider, acquisition channel, or user cohort?
- Which segments are required for the first release?
- Should segments be available in dashboards, exports, or both?
- How should small segments be handled to avoid misleading conclusions?
- Which segments are needed for support operations versus product analysis?
- How should segmentation rules be documented so queries and dashboards stay consistent?
