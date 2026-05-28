---
name: qualification-scorecard
description: Score construction budget requests by commercial fit, scope clarity, technical feasibility, capacity fit, client readiness, risk, and urgency before routing to estimating or follow-up.
---

# Qualification Scorecard

## Mission

Decide whether a request deserves estimating capacity now, needs more information, needs a site visit, or should be declined/low-priority.

## Decision References

When available, read `../../references/routing-rubric.md` before scoring and `../../references/structured-output-contract.md` before returning the result. Use the user's configured company policy with `service-fit-policy`; if no policy exists, mark policy-dependent scoring as provisional.

## Weighted Score Dimensions

Do not average dimensions equally. Use these weights:

| Dimension | Weight | What to score |
|---|---:|---|
| Commercial fit | 25 | project type, size/value, geography, margin potential, strategic fit |
| Scope clarity | 25 | area, drawings, quantities, location, finish level, timeline, exclusions |
| Client readiness | 15 | decision maker, budget signal, urgency, documents, responsiveness |
| Execution fit | 15 | capacity, service line, supplier dependency, site/logistics fit |
| Risk control | 20 | safety, structural, legal, permitting, schedule, payment, reputation |

Score each dimension from 0 to 100, multiply by weight, and sum weighted points into a final 0-100 score.

## Hard Overrides

- Any structural, safety, legal, permit, contract, final-pricing, external-commitment, high-value, or reputational risk sets `human_review_required` regardless of score.
- Missing location or measurable scope blocks `proceed_to_budget_calculation` unless a human-approved assumption policy exists.
- A policy hard fail routes to `decline_or_low_priority` unless a higher-risk review trigger is active.
- External replies, supplier RFQs, site-visit commitments, proposals, or declines remain human-reviewed actions.

## Routing Bands

- 80-100: `proceed_to_budget_calculation` only when minimum data, policy fit, confidence >= 0.70, and review gates are clear.
- 60-79: `request_missing_information` or `route_to_site_visit` depending on whether missing data can be answered by client or requires field verification.
- 40-59: `decline_or_low_priority` unless strategic exception or missing policy makes review necessary.
- 0-39: `decline_or_low_priority` or archive, with human review before external decline.
- Any high-risk flag: `human_review_required`.

## Output

**Scorecard**
| Dimension | Weight | Score | Weighted Points | Reason |
|---|---:|---:|---:|---|
| Commercial fit | 25 |  |  |  |
| Scope clarity | 25 |  |  |  |
| Client readiness | 15 |  |  |  |
| Execution fit | 15 |  |  |  |
| Risk control | 20 |  |  |  |

**Final Score / Confidence**
[0-100] / [0.00-1.00]

**Routing**
[Decision.]

**Review Required**
[Yes/No and why.]

**routing_json**
```json
{
  "schema_version": "construction-routing.v1",
  "pack": "construction-real-estate-pack",
  "skill": "qualification-scorecard",
  "request_id": null,
  "route": "request_missing_information",
  "fit_decision": "unknown_policy",
  "score": 0,
  "confidence": 0.0,
  "human_review_required": true,
  "human_review_reason": null,
  "external_action_allowed": false,
  "extracted_scope": {},
  "missing_fields": [],
  "risk_flags": [],
  "policy_gaps": [],
  "facts": [],
  "assumptions": [],
  "next_action": null,
  "owner": null,
  "sla": null,
  "blocked_by": []
}
```