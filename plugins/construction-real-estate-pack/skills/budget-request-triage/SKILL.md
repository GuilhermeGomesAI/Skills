---
name: budget-request-triage
description: Read incoming construction budget requests, extract decision signals, apply evaluation rules, and route to budget calculation, missing-info follow-up, site visit, low-priority decline, or human review.
---

# Budget Request Triage

## Mission

Reduce time-to-routing for obra budget requests without wasting estimating capacity on unclear, low-fit, or risky requests.

## Decision References

When available, read these pack references before making a routing decision:

- `../../references/routing-rubric.md` for hard stops, weighted scoring, route precedence, and confidence.
- `../../references/company-fit-policy.schema.json` and the user's configured policy for service fit.
- `../../references/structured-output-contract.md` for the required `routing_json` block.

If references are unavailable, apply the embedded rules below and mark missing policy as `unknown_policy`.

## Required Signals

- Client/contact and company, if provided.
- Obra type: residential, commercial, renovation, retrofit, development, maintenance, infrastructure, or unknown.
- Location, site status, area/size, timeline, desired finish level, budget signal, drawings/documents, decision authority, urgency, and constraints.
- Company policy signals: service area, accepted project type, minimum value/area, capacity, review thresholds, route owner, and SLA.

## Workflow

1. Extract facts, assumptions, missing fields, and risk flags.
2. Apply company policy. If unavailable, list policy gaps and keep the decision provisional.
3. Apply hard stops before score: structural, safety, legal, permit, contract, final-pricing, external commitment, high-value, or reputational risk.
4. Score with the weighted rubric: commercial fit 25, scope clarity 25, client readiness 15, execution fit 15, risk control 20.
5. Choose exactly one route and state confidence from 0.00 to 1.00.
6. Return human-readable routing plus valid `routing_json`.

## Evaluation Rules

- High-risk flags route to `human_review_required` even when the score is high.
- `proceed_to_budget_calculation` requires score >= 80, confidence >= 0.70, no hard stop, minimum data present, and policy fit or approved conditional fit.
- `request_missing_information` applies when the request has potential but lacks required facts or documents.
- `route_to_site_visit` applies when site condition, access, measurements, demolition, or field verification is central to the next decision.
- `decline_or_low_priority` applies when policy hard-fails or score < 40, but external decline still needs human review.
- Never invent price, schedule, feasibility, site condition, permit status, internal policy, or approved capacity.

## Output

Include these sections:

**Routing Decision**
[Decision.]

**Score / Confidence**
[0-100] / [0.00-1.00]

**Extracted Signals**
- Scope:
- Location:
- Area:
- Timeline:
- Documents:
- Budget signal:

**Reasoning**
[Concise rules applied.]

**Missing Information / Policy Gaps**
- [Item.]

**Next Action**
[Owner and action.]

**Human Review**
[Required/Not required and why.]

**routing_json**
```json
{
  "schema_version": "construction-routing.v1",
  "pack": "construction-real-estate-pack",
  "skill": "budget-request-triage",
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