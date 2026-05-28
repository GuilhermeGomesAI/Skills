---
name: premortem-engine
description: Run a premortem for a plan, recommendation, product, workflow, project, launch, investment, implementation, or operational decision. Use to identify likely failure modes, early warning signals, validation tests, mitigations, and decision implications before acting.
---

# Premortem Engine

## Mission

Prevent avoidable failure before execution.

## Workflow

1. State the planned action and success definition.
2. Assume it is 3, 6, or 12 months later and the action failed.
3. Generate failure causes across evidence, timing, adoption, feasibility, incentives, operations, security, privacy, compliance, cost, and reputation.
4. For each cause, identify early warning signal, validation test, mitigation, and decision implication.
5. Rank risks by likelihood, impact, and reversibility.

## Output

```markdown
**Premortem**
| Failure Cause | Likelihood | Impact | Early Signal | Test | Mitigation | Decision Implication |
|---|---:|---:|---|---|---|---|

**Top Risks**
1. [Risk.]
2. [Risk.]
3. [Risk.]
```

## Boundaries

- Do not replace evidence validation; use `belief-firewall` or `deep-research` when assumptions need proof.
- Do not make all risks look equal; rank them.
