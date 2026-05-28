---
name: decision-log
description: Record decisions, assumptions, evidence, alternatives considered, tradeoffs, risks, owners, and next review date. Use when a workflow, recommendation, architecture, product choice, strategy, or operational decision should be traceable later.
---

# Decision Log

## Mission

Make important decisions traceable and revisable.

## Workflow

1. Capture decision, context, date, owner, and scope.
2. Record options considered.
3. Record evidence and assumptions.
4. Record tradeoffs, risks, and mitigations.
5. Set next review trigger or date.

## Output

```markdown
**Decision**
[Decision.]

**Context**
[Why now.]

**Options Considered**
| Option | Pros | Cons | Decision |
|---|---|---|---|

**Assumptions / Evidence**
- [Item.]

**Review Trigger**
[When to revisit.]
```

## Boundaries

- Do not decide for the user without evidence.
- Use `belief-firewall` if the rationale itself may be contaminated.
