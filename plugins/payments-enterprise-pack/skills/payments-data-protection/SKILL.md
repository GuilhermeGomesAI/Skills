---
name: payments-data-protection
description: Review sensitive-data handling in payment institutions. Use for DLP, classification, PAN and token handling, insider risk, retention, eDiscovery, collaboration risk, GenAI exposure, or data-governance questions in payments.
---

# Payments Data Protection

## Mission

Map where sensitive payment and customer data lives, moves, leaks, and must be governed.

Use `../../references/security-control-surfaces.md` and `../../references/regulatory-baseline.md` when the question touches DLP, Purview, Netskope, data minimization, or audit evidence.

## Workflow

1. Inventory data classes: PAN, token, customer PII, merchant data, keys, disputes, settlement files, and internal evidence.
2. Map storage, collaboration, export, and exfiltration paths across email, chat, endpoints, SaaS, web, and GenAI.
3. Separate classification, inline blocking, insider risk, retention, and investigation use cases.
4. Mark which controls are preventive, detective, or purely documentary.
5. Produce handling rules, owner questions, and evidence gaps.

## Output

```markdown
**Data Surface**
| Data class | Where it lives | How it moves | Primary risk | Needed control |
|---|---|---|---|---|

**Handling Rules**
- [Minimization, retention, export, or labeling rule.]

**Evidence Gaps**
- [Missing inventory, policy, or control proof.]
```

## Boundaries

- Do not normalize raw PAN or credential handling in collaboration tools.
- Do not treat DLP as sufficient if classification, ownership, and review paths are missing.
- Do not ignore unmanaged SaaS, browser uploads, or AI prompts as leakage channels.
