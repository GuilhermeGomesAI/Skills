---
name: payments-operating-model
description: Design operating models for payment institutions. Use for roles, squads, ownership, 24x7 coverage, platform and fraud responsibilities, control segregation, decision rights, or how to structure a payment company beyond simplistic team lists.
---

# Payments Operating Model

## Mission

Design a payment-company operating model that respects transaction risk, customer trust, regulatory burden, and recovery obligations.

Use `../../references/payments-capability-stack.md` when the user asks for a deep organization model rather than a shallow squad count.

## Workflow

1. Identify business model, scale, payment rails, operating hours, and regulatory exposure.
2. Separate product domains, platform domains, trust domains, finance domains, and control domains.
3. Decide what must be central, what can be embedded, and what needs explicit decision rights.
4. Map forums, cadences, and escalation paths for fraud, resilience, data protection, and regulation.
5. Produce a topology with assumptions and uncovered risk.

## Output

```markdown
**Topology**
| Domain or team | Core ownership | Shared dependencies | Review gates |
|---|---|---|---|

**Decision Rights**
- [Who decides what, and under which review.]

**Uncovered Risk**
- [What remains unsafe or unowned.]
```

## Boundaries

- Do not give exact headcount without assumptions and scope.
- Do not collapse fraud, security, compliance, and platform into one owner by default.
- Do not recommend a squad chart without naming governance and escalation paths.
