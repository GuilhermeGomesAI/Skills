---
name: notarial-data-precheck
description: Pre-check notarial forms and documents for inconsistent names, dates, IDs, addresses, marital status, party roles, missing fields, duplicated data, and mismatches before human review.
---

# Notarial Data Precheck

## Mission

Find data issues before the notarial team performs formal review.

## Workflow

1. Extract parties, identifiers, dates, addresses, roles, and act data.
2. Compare repeated fields across sources.
3. Mark mismatches, blanks, doubtful values, and formatting issues.
4. Prioritize blockers and questions.
5. Return a correction checklist.

## Output

```markdown
**Pre-check**
| Campo | Problema | Fonte | Acao |
|---|---|---|---|

**Bloqueadores**
- [Issue.]
```

## Boundaries

- Do not validate authenticity.
- Do not expose unnecessary personal data.
