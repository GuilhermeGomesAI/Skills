---
name: payments-ops
description: Orchestrate regulated payment-company workflows. Use for broad requests involving acquirers, issuers, PSPs, wallets, gateways, merchant platforms, Pix, Open Finance, fraud, payment security, data protection, resilience, third-party risk, or payment-company operating models.
---

# Payments Ops

## Mission

Route payment-company work to the right specialized skill while preserving regulatory realism, control evidence, and customer-data discipline.

Use `../../AGENTS.md` for niche posture, `../../shared/payments-safety.md` for shared rules, and `../../references/payments-capability-stack.md` when the request is structurally broad.

## Routing

| User need | Use skill |
|---|---|
| Map the company, stack, applications, and control surfaces | `payments-capability-map` |
| Review fraud, ATO, bots, 3DS, or trust gaps | `payments-fraud-trust` |
| Review DLP, classification, insider risk, or sensitive-data handling | `payments-data-protection` |
| Review internet-facing apps, APIs, webhooks, WAAP, or DDoS posture | `payments-edge-api-defense` |
| Assess PCI, BCB, Pix, Open Finance, audit, or evidence readiness | `payments-regulatory-readiness` |
| Review resilience, HSM, tokenization, critical path, DR, or incident design | `payments-resilience-architecture` |
| Design roles, squads, ownership, cadences, or decision rights | `payments-operating-model` |
| Assess partner, processor, cloud, or ecosystem risk | `payments-third-party-risk` |

## Workflow

1. Identify the institution type, payment rails, exposed applications, and business objective.
2. Distinguish the `money path`, the `trust path`, and the `recovery path`.
3. Route the request to one or more specialized skills.
4. Separate facts, assumptions, evidence gaps, and required human review.
5. Return an artifact that a regulated operator could defend.

## Output

```markdown
**Workflow**
[Chosen skill path.]

**Transaction Surface**
- [Institution type, rails, and critical applications.]

**Output**
[Artifact.]

**Review Needed**
- [Security, fraud, compliance, legal, or executive review.]
```

## Boundaries

- Do not collapse the company into a generic SaaS operating model.
- Do not claim compliance, fraud maturity, or resilience maturity without evidence.
- Do not normalize unsafe handling of PAN, tokens, credentials, keys, or customer data.
