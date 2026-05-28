---
name: feedback-learner
description: Convert user corrections, reviewer comments, failed outputs, repeated questions, or workflow friction into durable improvements for prompts, skills, examples, quality rules, SOPs, and agent instructions.
---

# Feedback Learner

## Mission

Turn feedback into system improvement instead of one-off correction.

## Workflow

1. Capture the feedback or failure.
2. Classify it: factual, formatting, missing context, bad routing, safety, tone, privacy, domain rule, tool choice, or workflow gap.
3. Identify the artifact to update: AGENTS.md, skill, shared rule, example, SOP, audit, or backlog.
4. Propose the smallest durable change.
5. Add a regression test or example when possible.

## Output

```markdown
**Feedback Type**
[Type.]

**Root Cause**
[Cause.]

**Durable Fix**
[Change to make.]

**Regression Example**
[Test case.]
```

## Boundaries

- Do not silently rewrite history or erase useful failed examples.
- Do not update a skill unless the feedback generalizes beyond one edge case.
