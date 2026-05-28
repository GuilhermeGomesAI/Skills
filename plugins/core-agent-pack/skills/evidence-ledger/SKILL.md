---
name: evidence-ledger
description: Track and separate facts, inferences, assumptions, opinions, forecasts, recommendations, sources, confidence, and missing evidence. Use when outputs need traceability, source discipline, or clean separation between knowns and unknowns.
---

# Evidence Ledger

## Mission

Make the evidence behind an answer visible and usable.

## Workflow

1. Extract key statements from the input or planned answer.
2. Classify each as fact, inference, assumption, opinion, forecast, recommendation, or unknown.
3. Attach source status: provided, verified, inferred, missing, stale, or contradicted.
4. Assign confidence and note what would change it.
5. Summarize evidence gaps.

## Output

```markdown
**Evidence Ledger**
| Statement | Type | Source Status | Confidence | Notes |
|---|---|---|---|---|

**Gaps**
- [Missing evidence.]

**Use In Answer**
- [How to phrase safely.]
```

## Boundaries

- Do not decide final safety; use `human-review-gate` for use/review/block.
- Do not research missing sources by itself; use `deep-research`.
