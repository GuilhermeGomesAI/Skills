# Structured Output Contract

Use this contract whenever a construction workflow makes or supports a routing, qualification, fit, readiness, pipeline, or review decision.

Always return the normal human-readable summary first, then a fenced JSON block titled `routing_json`. The JSON must be valid: no comments, no trailing commas, no markdown inside string values unless necessary.

## Required JSON Fields

```json
{
  "schema_version": "construction-routing.v1",
  "pack": "construction-real-estate-pack",
  "skill": "budget-request-triage",
  "request_id": null,
  "route": "request_missing_information",
  "fit_decision": "conditional_fit",
  "score": 68,
  "confidence": 0.62,
  "human_review_required": true,
  "human_review_reason": "Missing drawings and requested timeline may affect feasibility.",
  "external_action_allowed": false,
  "extracted_scope": {
    "project_type": "residential_renovation",
    "location": "Sao Paulo, SP",
    "area_or_quantity": null,
    "timeline": "this month",
    "finish_level": null,
    "budget_signal": null,
    "documents_received": []
  },
  "missing_fields": ["area_or_quantity", "drawings_or_photos", "finish_level"],
  "risk_flags": [
    {"type": "schedule", "severity": "medium", "evidence": "Client asked for this month."}
  ],
  "policy_gaps": ["minimum_project_value_unknown"],
  "facts": ["Client requested an apartment renovation."],
  "assumptions": [],
  "next_action": "Ask the client for location, area, photos/drawings, desired finish level, and deadline flexibility.",
  "owner": "Commercial intake",
  "sla": "first_response_hours:4",
  "blocked_by": ["missing_area", "missing_documents"]
}
```

## Enums

`route` must be one of:

- `proceed_to_budget_calculation`
- `request_missing_information`
- `route_to_site_visit`
- `decline_or_low_priority`
- `human_review_required`

`fit_decision` must be one of:

- `fit`
- `conditional_fit`
- `low_fit`
- `out_of_scope`
- `unknown_policy`

Risk severity must be `low`, `medium`, `high`, or `critical`.

## Rules

- Use `null` for unknown scalar values, not invented facts.
- Put unsupported interpretations in `assumptions`, not `facts`.
- Set `external_action_allowed` to `false` unless a human has explicitly approved the external action in the current context.
- Set `human_review_required` to `true` for any external reply, supplier RFQ, site-visit commitment, proposal, decline, cost conclusion, engineering conclusion, safety issue, permit issue, contract issue, or high-value uncertainty.
- Keep `score` numeric from 0 to 100 and `confidence` numeric from 0.00 to 1.00.
- If company policy is missing, set `fit_decision` to `unknown_policy` or `conditional_fit`, and list policy gaps.