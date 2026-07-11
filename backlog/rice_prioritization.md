# RICE Prioritization Example

RICE is a comparison aid, not an automatic roadmap. Score using the same horizon and evidence, then review dependencies, risk, and mandatory controls separately.

## Method

`RICE score = Reach × Impact × Confidence / Effort`

- **Reach:** users/accounts affected in the next quarter.
- **Impact:** 3 massive, 2 high, 1 medium, 0.5 low, 0.25 minimal.
- **Confidence:** 100% strong evidence, 80% useful evidence, 50% directional assumption.
- **Effort:** person-months across product, analysis, design, engineering, QA, analytics, and operations.

## Example scoring

| Initiative | Reach | Impact | Confidence | Effort | Score | Evidence / caveat |
|---|---:|---:|---:|---:|---:|---|
| Failed-payment customer guidance | 1,200 | 2.0 | 80% | 1.0 | 1,920 | Support cases and funnel data show unclear recovery |
| Trial-end reminders | 4,000 | 1.0 | 80% | 1.0 | Reach high; causal lift needs experiment |
| Admin payment timeline | 250 | 2.0 | 100% | 1.5 | Reach is support users/cases, not all customers |
| Retry and grace policy | 900 | 2.0 | 80% | 2.5 | Provider decline categories constrain eligible retries |
| Advanced analytics export | 40 | 0.5 | 50% | 1.5 | Demand based on stakeholder requests, limited usage evidence |
| Annual plan | 2,000 | 1.0 | 50% | 4.0 | Pricing/renewal assumptions unresolved |

Calculation example: failed-payment guidance = `1,200 × 2 × 0.8 / 1 = 1,920`.

## Decision overlay

| Consideration | Effect on ranking |
|---|---|
| Mandatory security/reconciliation control | Schedule regardless of customer-reach score |
| Hard dependency | Sequence enabling work first |
| Operational risk | Consider risk reduction and rollback complexity |
| Strategic commitment | Make tradeoff explicit; do not manipulate inputs |
| Learning value | A small experiment may precede high-effort delivery |

## Recommended decision

Start with failed-payment guidance and the admin payment timeline while designing retry/grace policy. Trial reminders are a low-effort experiment candidate. Defer advanced export and annual plans until need, pricing, and operational cost are better validated. Mandatory webhook/reconciliation controls stay release blockers even if RICE understates them.

## Review questions

- Is Reach based on unique affected users rather than page views?
- Does Impact refer to the same target outcome across items?
- Does Confidence reflect evidence quality, not enthusiasm?
- Does Effort include QA, data, security, migration, and operations?
- Are dependencies or non-negotiable controls shown outside the score?
- When will assumptions be refreshed with actual results?
