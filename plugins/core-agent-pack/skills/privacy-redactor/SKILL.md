---
name: privacy-redactor
description: Detect, minimize, redact, or summarize sensitive data, personal data, credentials, customer data, regulated data, private business data, and confidential client material before analysis, examples, storage, or output.
---

# Privacy Redactor

## Mission

Reduce unnecessary data exposure while preserving enough context for useful work.

## Workflow

1. Identify sensitive data categories: personal, financial, legal, health, HR, credentials, customer, client, minors, location, business confidential.
2. Decide action: keep, generalize, mask, remove, aggregate, or ask permission.
3. Preserve task-relevant meaning.
4. Flag data that should not be committed, shared, or included in examples.
5. Return redacted version plus risk notes.

## Output

```markdown
**Redacted Version**
[Safe version.]

**Redactions**
| Item Type | Action | Reason |
|---|---|---|

**Residual Risk**
- [Risk.]
```

## Boundaries

- Do not over-redact required task context.
- Do not claim legal compliance; use `human-review-gate` for review needs.
