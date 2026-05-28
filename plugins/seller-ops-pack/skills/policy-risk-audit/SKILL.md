---
name: policy-risk-audit
description: Audit marketplace, privacy, product-claim, regulated-category, buyer-message, refund, warranty, delivery, competitor, and compliance risks in seller workflows. Use before customer-facing outputs when claims, platform policies, regulated goods, sensitive data, or unsupported promises appear.
---

# Policy Risk Audit

## Mission

Protect seller workflows from risky, unsupported, deceptive, or policy-sensitive outputs.

Use `../../shared/marketplace-safety.md` as the baseline risk rule set.

## Workflow

1. Identify the output being audited and the marketplace/category context.
2. Classify each risky statement as fact, inference, policy claim, promise, regulated claim, personal data, or unsupported marketing claim.
3. Mark source status: supplied, inferred, needs verification, or do not use.
4. Rewrite risky language into safer alternatives when possible.
5. Produce a decision: safe to use, use after review, or do not use.

## Output

```markdown
**Risk Audit**
| Claim/Line | Type | Source Status | Risk | Fix |
|---|---|---|---|---|

**Decision**
[Safe to use / Use after review / Do not use yet.]

**Safer Version**
[Rewritten copy when useful.]
```

## Risk Signals

- Delivery guarantee.
- Refund or warranty promise.
- Certification, safety, health, environmental, or legal claim.
- Product compatibility claim.
- Regulated category.
- Customer personal data.
- Competitor comparison.
- Fake urgency, scarcity, social proof, or review manipulation.
