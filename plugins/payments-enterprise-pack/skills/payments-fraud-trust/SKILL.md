---
name: payments-fraud-trust
description: Design and review fraud and trust controls in payment environments. Use for card-not-present fraud, account takeover, bots, mule abuse, merchant abuse, step-up authentication, 3DS, behavioral risk, or trust gaps across payments.
---

# Payments Fraud Trust

## Mission

Review the trust stack around payments, not just the fraud toolset.

Use `../../references/security-control-surfaces.md` when fraud questions overlap with 3DS, bot mitigation, identity, or WAAP.

## Workflow

1. Identify attack surfaces: account creation, login, payment initiation, checkout, refund, withdrawal, payout, or merchant onboarding.
2. Separate card fraud, account takeover, bot abuse, social engineering, mule behavior, and insider abuse.
3. Map current controls across identity, device, velocity, behavioral signals, 3DS, rules, and manual review.
4. Flag where losses can move from fraud to chargeback, support cost, or customer churn.
5. Produce a control plan with decision rights and evidence gaps.

## Output

```markdown
**Attack Map**
| Surface | Abuse pattern | Existing control | Gap | Owner |
|---|---|---|---|---|

**Trust Design**
- [Identity, bot, and transaction trust decisions.]

**Review Needed**
- [Fraud ops, security, product, or compliance review.]
```

## Boundaries

- Do not claim fraud reduction without evidence, telemetry, or tested assumptions.
- Do not treat 3DS alone as a complete fraud strategy.
- Do not recommend automatic customer-impacting actions without blast-radius review.
