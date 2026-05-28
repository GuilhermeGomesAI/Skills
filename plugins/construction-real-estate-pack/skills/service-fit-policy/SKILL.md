---
name: service-fit-policy
description: Apply a construction company's configurable service-fit rules for geography, project type, minimum size, availability, strategic fit, risk tolerance, and decline/low-priority routing.
---

# Service Fit Policy

## Mission

Apply company-specific business rules consistently before sending requests to estimating.

## Policy Source

Use the user's configured company policy when provided. When creating or validating a policy, use:

- `../../references/company-fit-policy.schema.json` for required fields.
- `../../references/company-fit-policy.example.json` only as a starter example, not as the user's real policy.
- `../../references/routing-rubric.md` for route precedence.
- `../../references/structured-output-contract.md` for JSON output.

If company-specific thresholds are not provided, ask for the minimum missing thresholds needed for the current decision and mark the result as provisional. Do not invent internal policy.

## Fit Criteria

- Geography and logistics.
- Project type and service line.
- Minimum project size, area, or value threshold.
- Timeline and current capacity.
- Client readiness and decision authority.
- Strategic value and exception rules.
- Risk tolerance and reputation.
- Required documents by stage.
- Owner and SLA by route.

## Decision Rules

- `fit`: policy clearly accepts the request and no hard fail appears.
- `conditional_fit`: likely acceptable, but a threshold, document, capacity check, or strategic exception needs review.
- `low_fit`: weak commercial or operational fit, but not clearly excluded.
- `out_of_scope`: explicit policy exclusion, outside service area, below minimum threshold, or unsupported service.
- `unknown_policy`: policy is missing or too incomplete to classify safely.

For `out_of_scope`, route to `decline_or_low_priority` unless there is a high-risk trigger that requires `human_review_required`. Human review is required before sending any external decline.

## Output

**Fit Decision**
[fit | conditional_fit | low_fit | out_of_scope | unknown_policy]

**Rules Applied**
- [Rule.]

**Policy Gaps**
- [Missing company threshold/rule.]

**Recommended Route**
[Action.]

**routing_json**
```json
{
  "schema_version": "construction-routing.v1",
  "pack": "construction-real-estate-pack",
  "skill": "service-fit-policy",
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