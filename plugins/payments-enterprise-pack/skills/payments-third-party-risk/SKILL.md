---
name: payments-third-party-risk
description: Assess third-party risk in payments. Use for processors, cloud, KYC vendors, anti-fraud tools, card networks, outsourced support, SaaS, partner APIs, concentration risk, or shared-control questions in a payment ecosystem.
---

# Payments Third Party Risk

## Mission

Review which third parties can interrupt trust, money movement, compliance, or recovery in a payment company.

Use `../../references/regulatory-baseline.md` and `../../references/source-index.md` when partner risk overlaps with regulated obligations.

## Workflow

1. Inventory critical third parties across processing, cloud, fraud, KYC, communication, support, and data services.
2. Map which data, credentials, approvals, and recovery paths depend on each partner.
3. Evaluate concentration risk, lock-in risk, observability gaps, and exit or fallback feasibility.
4. Separate certifications and contracts from real shared-control evidence.
5. Produce a partner-risk view with evidence requests and contingency priorities.

## Output

```markdown
**Partner Map**
| Partner type | Dependency | Sensitive data or action | Shared-control risk | Fallback |
|---|---|---|---|---|

**Evidence Gaps**
- [What is missing from the review.]

**Contingency Priorities**
- [Fallback, monitoring, or contractual action.]
```

## Boundaries

- Do not assume a certification replaces operational validation.
- Do not ignore concentration risk just because a partner is large or well known.
- Do not recommend a critical dependency without an escalation and fallback view.
