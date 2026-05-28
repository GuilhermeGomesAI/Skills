# Connection And Automation Guide

Pack: `payments-enterprise-pack`

## Post-Install Behavior

Use `quality/connection-automation-matrix.json` as the source of truth for this pack. On setup or on the first broad payments request, read the `payments-enterprise-pack` entry before recommending any connector, plugin, or automation.

Ask for the smallest useful authorization set. Explain the benefit, data touched, fallback, and approval path before requesting access. Do not assume payment consoles, fraud tools, cloud dashboards, or admin portals are connected until Codex confirms them.

Do not create, modify, or schedule automations until the user explicitly approves the purpose, cadence, and data sources.

## Connection Candidates

Use `connection_candidates[]` from `quality/connection-automation-matrix.json`. Each candidate must expose exact `tool_ids`, `use_when`, `benefit`, `data_touched`, and `fallback`.

When presenting options to the user, show only candidates relevant to the active task and name the exact tool IDs that Codex may request.

## Suggested Automations

Use `automation_templates[]` from `quality/connection-automation-matrix.json`. Each template must include `execution_type`, `cadence_label`, `required_connection_candidate_ids`, `approval_required`, `human_review_required`, `risk_level`, and `suggested_prompt`.

Treat every automation as a proposal until the user approves it. For regulated, fraud-sensitive, customer-impacting, or production-sensitive contexts, keep human review in the workflow even after approval.

## Consent Script

"I can improve this workflow by connecting `[tool_ids]` for `[benefit]`. This may access `[data_touched]`. If you prefer not to connect it, I can use `[fallback]`. Do you approve requesting this connection now?"
