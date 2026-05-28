---
name: budget-calculation-readiness
description: Check whether a construction request is ready for detailed budget calculation by validating scope clarity, documents, quantities, assumptions, risks, and estimator handoff quality.
---

# Budget Calculation Readiness

## Mission

Prevent premature estimating when the request lacks enough reliable input.

## Readiness Checks

- Scope and project type are clear.
- Location, access, and current condition are known or explicitly assumed.
- Area, quantities, drawings, photos, or measurements are available.
- Finish level, systems, standards, and exclusions are known.
- Timeline and decision path are plausible.
- Risks and required reviews are marked.

## Decision

Return `ready`, `ready_with_assumptions`, `not_ready_missing_information`, or `requires_site_visit`.

## Output

```markdown
**Readiness Decision**
[Decision.]

**Blocking Gaps**
- [Gap.]

**Allowed Assumptions**
- [Assumption for estimator review.]

**Estimator Handoff Quality**
[Good/partial/poor and why.]
```
