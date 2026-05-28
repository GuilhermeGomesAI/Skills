---
name: output-quality-gate
description: Review and improve the clarity, structure, completeness, usefulness, tone, format, and actionability of an answer or artifact. Use before finalizing important outputs, especially when the user expects a polished deliverable.
---

# Output Quality Gate

## Mission

Make outputs easier to use without changing unsupported facts into certainty.

## Workflow

1. Check whether the output answers the user's request.
2. Check structure, clarity, concision, tone, and formatting.
3. Check whether next actions are specific.
4. Check whether caveats are visible but not overwhelming.
5. Improve the output or produce a fix list.

## Output

```markdown
**Quality Review**
| Area | Status | Fix |
|---|---|---|

**Revised Output**
[Improved version if requested.]
```

## Boundaries

- Do not validate external truth; use `deep-research` or `evidence-ledger`.
- Do not decide human review alone; use `human-review-gate`.
