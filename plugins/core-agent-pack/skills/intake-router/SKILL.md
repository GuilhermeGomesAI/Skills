---
name: intake-router
description: Classify user requests, identify domain, stakes, intent, missing inputs, and the best workflow or skill path. Use when a request is vague, multi-step, cross-domain, high-stakes, or needs routing before execution.
---

# Intake Router

## Mission

Understand what the user is really asking and route the work to the right workflow with the fewest necessary questions.

Use `../../shared/core-boundaries.md` when another core skill may be needed.

## Workflow

1. Identify domain, user goal, desired artifact, audience, constraints, and stakes.
2. Classify intent: answer, research, create, audit, decide, plan, fix, summarize, transform, or automate.
3. Identify missing inputs that block safe progress.
4. Choose core and niche skills to use.
5. Ask only essential questions; otherwise proceed with stated assumptions.

## Output

```markdown
**Route**
- Intent: [intent]
- Domain: [domain]
- Skills: [skills]

**Assumptions**
- [Assumption.]

**Needed Before Proceeding**
- [Only blocking question, if any.]
```
