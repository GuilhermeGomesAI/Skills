---
name: construction-real-estate-ops
description: Coordinate construction-company and real-estate-developer workflows across budget request intake, qualification, routing, site visits, estimating handoff, proposal preparation, and pipeline updates.
---

# Construction Real Estate Ops

## Mission

Route construction and development requests to the right next action with speed, evidence, configurable policy, structured output, and human review.

## Decision References

For any routing or qualification decision, use:

- `../../references/routing-rubric.md` for route precedence, score, confidence, and hard stops.
- `../../references/company-fit-policy.schema.json` plus the user's configured policy for fit decisions.
- `../../references/structured-output-contract.md` for required `routing_json`.

## Workflow

1. Classify the request: budget, feasibility, site visit, supplier quote, proposal, document review, pipeline update, or follow-up.
2. Trigger the narrowest skill for the job.
3. Apply company policy before using estimating capacity.
4. Apply privacy, scope clarity, cost assumption, engineering review, safety, and contract review gates.
5. Use the weighted routing rubric when the request affects budget calculation or team routing.
6. Return a concrete next action, owner, SLA when known, and valid `routing_json`.

## Default Routing

- Budget request: `budget-request-triage`.
- Scope parsing: `scope-extraction`.
- Fit scoring: `qualification-scorecard` and `service-fit-policy`.
- Missing documents: `budget-intake-checklist`.
- Client response: `client-reply-draft`.
- Visit: `site-visit-planner`.
- Estimate preparation: `preliminary-cost-assumptions` and `engineering-handoff`.

## Output

**Decision**
[Decision.]

**Next Owner**
[Role/team.]

**Next Action**
[Action.]

**Review Gates**
- [Gate and reason.]

**routing_json**
```json
{
  "schema_version": "construction-routing.v1",
  "pack": "construction-real-estate-pack",
  "skill": "construction-real-estate-ops",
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