# Core Skill Boundaries

Use this guide to avoid overlap between core skills.

| Need | Use | Avoid Using |
|---|---|---|
| Understand ambiguous request | `intake-router` | `audit-gate` |
| Choose tools or sources | `tool-orchestrator` | `deep-research` unless researching |
| Validate DevSecOps/security risk before technical action | `devsecops-security-validator` | `audit-gate`, `privacy-redactor`, or `human-review-gate` alone |
| Challenge an important premise before agreeing | `epistemic-challenge` | `belief-firewall` unless auditing contamination |
| Gather and synthesize external facts | `deep-research` | `belief-firewall` alone |
| Decide whether a belief is contaminated | `belief-firewall` | `output-quality-gate` |
| Run Conselho, subagents, agent debate, or multi-perspective deliberation | `deliberation-council` | `premortem-engine` or `scenario-planner` alone |
| Track fact vs inference | `evidence-ledger` | `audit-gate` as first step |
| Simulate failure of a plan | `premortem-engine` | `scenario-planner` unless comparing futures |
| Compare future scenarios | `scenario-planner` | `premortem-engine` alone |
| Remove sensitive data | `privacy-redactor` | `human-review-gate` alone |
| Decide direct use vs review/block | `human-review-gate` | `output-quality-gate` |
| Improve clarity and completeness | `output-quality-gate` | `belief-firewall` |
| Final response review | `audit-gate` | `deep-research` unless facts are missing |
| Record decision rationale | `decision-log` | `evidence-ledger` only |
| Convert repeated work to procedure | `sop-builder` | `decision-log` |
| Capture user correction into system improvement | `feedback-learner` | `audit-gate` |

## Escalation Rule

If a task is high-stakes, technical, externally verifiable, or security-relevant, prefer this sequence:

1. `intake-router`
2. `tool-orchestrator`
3. `devsecops-security-validator` before risky technical action
4. `epistemic-challenge`
5. `deep-research` if current facts, vulnerabilities, advisories, standards, or vendor guidance matter
6. `evidence-ledger`
7. `belief-firewall`
8. `deliberation-council` when Conselho, subagents, debate, red team/blue team, or multi-perspective review is requested or materially useful
9. `premortem-engine` or `scenario-planner`
10. `privacy-redactor`
11. `human-review-gate`
12. `output-quality-gate`
13. `audit-gate`

## DevSecOps Boundary

Use `devsecops-security-validator` as the technical security gate for code, repository, command execution, dependency, CI/CD, infrastructure, cloud, container, secret, connector, automation, deployment, and production-data work.

It detects and classifies security risk. It does not redact data by itself, approve regulated or production decisions, replace specialized npm/repo supply-chain scanning, or perform final response audit.

## Council Authorization Boundary

When the user asks for `Conselho`, `use the council`, subagents, delegation, or parallel agents, `deliberation-council` may create real subagents for analysis, research, debate, and recommendation.

This does not authorize subagents to modify files, connect plugins, create automations, send messages, execute external actions, or approve regulated decisions without separate approval.
