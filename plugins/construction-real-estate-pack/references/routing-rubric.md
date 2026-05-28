# Construction Routing Rubric

Use this reference for budget triage, qualification scorecards, service-fit checks, and pipeline routing. The goal is consistent routing, not final engineering or pricing.

## Decision Order

1. Extract facts and separate assumptions.
2. Apply the configured company policy from `company-fit-policy.schema.json` or the user's provided policy.
3. Apply hard stops and escalation triggers.
4. Score the request with the weighted rubric.
5. Choose the route using the routing map.
6. Emit the structured output contract from `structured-output-contract.md`.

## Minimum Data For Budget Calculation

A request can only route to `proceed_to_budget_calculation` when these fields are present or explicitly approved as assumptions:

- Project type and subtype.
- Location inside or conditionally inside the service area.
- Measurable scope: area, quantity, drawings, photos, or enough dimensions for an estimator to start.
- Current site status or known need for site visit.
- Desired timeline.
- Finish/specification level or an approved default assumption.
- Documents received and documents missing.
- Client/contact and decision path, when available.

## Hard Stops

Set route to `human_review_required` when any item appears:

- Structural change, demolition, foundation, load-bearing element, shoring, facade, roof structure, or safety-critical scope.
- Permit, licensing, zoning, condominium approval, public authority, environmental, labor, warranty, or contract-sensitive uncertainty.
- Final price, binding deadline, feasibility guarantee, technical conclusion, or external commitment requested before estimator/engineering review.
- High-value project above the company review threshold.
- Reputational, strategic, payment, litigation, or client-conflict risk.
- Contradictory documents or scope that could materially change cost, schedule, safety, or legal exposure.

Set route to `decline_or_low_priority` when a policy hard fail appears and no higher-risk review trigger is active:

- Outside service area with no strategic exception.
- Outside accepted project types or explicitly excluded service.
- Below minimum value/area with no exception.
- Timeline clearly incompatible with capacity or policy.
- Client is not commercially qualified and there is no strategic reason to continue.

Human review is still required before sending an external decline.

## Weighted Score

Score each dimension from 0 to 100, then multiply by weight.

| Dimension | Weight | 0-39 | 40-69 | 70-89 | 90-100 |
|---|---:|---|---|---|---|
| Commercial fit | 25 | Out of market or low value | Marginal value or unclear margin | Good fit | Ideal project and margin signal |
| Scope clarity | 25 | No measurable scope | Partial scope with major gaps | Mostly clear | Clear scope, docs, quantities |
| Client readiness | 15 | No decision path or weak intent | Some intent, missing budget/timing | Qualified contact and urgency | Decision maker, budget signal, urgency |
| Execution fit | 15 | No capacity or wrong service | Capacity uncertain | Feasible with normal review | Strong capacity and supplier fit |
| Risk control | 20 | High uncontrolled risk | Material risk needs review | Normal risk with mitigations | Low risk and clear mitigations |

Final score = sum(weighted points). Do not average dimensions equally.

## Routing Map

- `proceed_to_budget_calculation`: final score >= 80, no hard stop, minimum data present, service fit is `fit` or approved `conditional_fit`, confidence >= 0.70.
- `request_missing_information`: project has potential, no policy hard fail, no urgent site-visit blocker, but required facts or documents are missing.
- `route_to_site_visit`: site condition, access, measurements, demolition, installation constraints, or field verification is central to the next decision.
- `decline_or_low_priority`: policy hard fail, final score < 40, or low commercial fit without strategic exception.
- `human_review_required`: any hard stop, high-risk flag, sensitive external action, or score/route conflict.

## Tie Breakers

- High risk beats high score.
- Missing location blocks budget calculation.
- Missing measurable scope blocks budget calculation unless the company policy explicitly allows assumption-based pre-estimates.
- Site uncertainty beats missing-info follow-up when field verification is necessary to ask the right questions.
- External communication, supplier RFQ, site-visit commitment, proposal, or decline always requires human approval.

## Confidence

- `high`: enough facts and documents to justify the route.
- `medium`: route is plausible but policy or documents are incomplete.
- `low`: facts are sparse, contradictory, or mostly assumptions.

Use numeric confidence from 0.00 to 1.00 in the JSON output.