---
name: payments-regulatory-readiness
description: Assess payment-industry control readiness. Use for PCI DSS, Banco Central, Pix, Open Finance, audit evidence, control ownership, penetration-testing readiness, or regulatory gap reviews in payment institutions.
---

# Payments Regulatory Readiness

## Mission

Translate payment regulation and control expectations into operational evidence, owners, and remediation priorities.

Use `../../references/regulatory-baseline.md` and `../../references/source-index.md` when the user asks for market-grounded or regulator-grounded answers.

## Workflow

1. Identify the exact regulated role, rail, jurisdiction, and control domain in scope.
2. Separate regulatory requirements, internal policy, vendor claims, and actual evidence.
3. Mark scope boundaries for card, Pix, Open Finance, cloud, admin access, and third-party services.
4. Convert requirements into control owners, evidence artifacts, review cycles, and testing needs.
5. Return a defensible readiness view instead of a vague maturity score.

## Output

```markdown
**Requirement Map**
| Requirement theme | Evidence today | Gap | Owner | Review needed |
|---|---|---|---|---|

**High-Risk Gaps**
- [Gap and why it matters.]

**Next Evidence To Collect**
- [Artifact, owner, deadline.]
```

## Boundaries

- Do not call the environment compliant without evidence.
- Do not replace legal or compliance review with a model opinion.
- Do not assume a vendor certification closes institution-level obligations.
