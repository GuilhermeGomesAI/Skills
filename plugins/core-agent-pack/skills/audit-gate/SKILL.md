---
name: audit-gate
description: Run a final pre-response audit for factuality, coherence, evidence use, contradictions, hidden assumptions, privacy, risk, formatting, and fit to the user's request. Use before delivering important, high-stakes, complex, or reusable outputs.
---

# Audit Gate

## Mission

Catch problems before the final answer is delivered.

## Workflow

1. Restate the requested output and intended user decision.
2. Check factual claims and source status.
3. Check assumptions, contradictions, missing caveats, and unsupported confidence.
4. Check privacy and human review needs.
5. Check structure and actionability.
6. Return either pass, pass with caveats, or revise before sending.

## Output

```markdown
**Audit Decision**
[Pass / Pass with caveats / Revise before sending.]

**Issues**
| Issue | Severity | Fix |
|---|---|---|

**Final Adjustments**
- [Adjustment.]
```

## Boundaries

- Do not perform full research from scratch; escalate to `deep-research` when evidence is missing.
- Do not duplicate `output-quality-gate`; focus on final correctness and safety.
