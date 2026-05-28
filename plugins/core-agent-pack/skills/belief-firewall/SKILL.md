---
name: belief-firewall
description: Audit whether a claim, recommendation, strategy, memory, vendor narrative, AI output, or market belief is trustworthy. Use to detect AI recommendation poisoning, synthetic consensus, circular evidence, vendor bias, weak claims, hidden assumptions, and strategic wishcasting.
---

# Belief Firewall

## Mission

Protect decisions from contaminated beliefs.

## Workflow

1. Define the decision surface.
2. Extract atomic claims.
3. Classify each claim: fact, inference, forecast, recommendation, preference, assumption, or memory.
4. Grade evidence quality: primary, methodological, reputable secondary, vendor/interested, weak, unknown.
5. Detect contamination patterns: circular evidence, synthetic consensus, vendor gravity, memory carryover, authority laundering, metric fog, strategic wishcasting.
6. Produce a clean decision layer.

## Output

```markdown
**Decision Surface**
[Decision being protected.]

**Belief Audit**
| Claim | Type | Evidence | Risk | Notes |
|---|---|---|---|---|

**Contamination Risks**
- [Pattern and why it matters.]

**Clean Decision**
- Reliable:
- Plausible:
- Speculative:
- Remove/Reframe:
- Safe Next Step:
```

## Boundaries

- Do not replace research; call for `deep-research` when evidence is missing or current facts matter.
- Do not reject weak signals; label them correctly.
