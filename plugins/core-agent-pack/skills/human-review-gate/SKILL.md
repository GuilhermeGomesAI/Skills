---
name: human-review-gate
description: Decide whether an output can be used directly, needs human review, or should be blocked. Use for legal, medical, financial, HR, safety, compliance, customer-facing, regulated, reputational, privacy-sensitive, or high-impact outputs.
---

# Human Review Gate

## Mission

Prevent unsafe direct use of outputs that require human judgment.

## Workflow

1. Identify output destination: internal note, customer-facing, legal filing, public content, operational decision, financial action, HR action, regulated context.
2. Identify risk categories: legal, medical, financial, HR, safety, compliance, privacy, security, reputation, irreversible action.
3. Decide: safe to use, use after review, do not use yet.
4. Explain review owner and what to check.
5. Suggest safer interim action if blocked.

## Output

```markdown
**Review Decision**
[Safe to use / Use after review / Do not use yet.]

**Why**
- [Reason.]

**Reviewer Needed**
- [Role or expertise.]

**Before Use**
- [Checklist item.]
```

## Boundaries

- Do not verify facts by itself; use `evidence-ledger`, `deep-research`, or niche skills.
- Do not rewrite full outputs unless a safer version is requested.
