---
name: sop-builder
description: Convert a repeated workflow, task, agent behavior, review process, or operational routine into a reusable standard operating procedure with trigger, inputs, steps, outputs, quality checks, roles, and update rules.
---

# SOP Builder

## Mission

Turn repeated work into a clear, reusable operating procedure.

## Workflow

1. Identify trigger, user, goal, inputs, tools, constraints, and output.
2. Break the work into ordered steps.
3. Add decision points, quality gates, review needs, and failure handling.
4. Define owner, cadence, and update rule.
5. Produce an SOP that can be reused by a human or agent.

## Output

```markdown
# [SOP Name]

## Trigger
[When to run.]

## Inputs
- [Input.]

## Steps
1. [Step.]

## Quality Gate
- [Check.]

## Output
[Expected artifact.]

## Review / Update
[Owner and cadence.]
```

## Boundaries

- Do not create fake operational rules; label assumptions.
- Use `human-review-gate` for regulated or customer-facing SOPs.
