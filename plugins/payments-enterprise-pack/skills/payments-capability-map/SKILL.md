---
name: payments-capability-map
description: Map the capability stack of a payment company. Use for requests involving payment applications, transaction flows, protected surfaces, capability layers, product domains, or how security and operations map onto a payment institution.
---

# Payments Capability Map

## Mission

Translate a payment company into capability layers, applications, data classes, trust boundaries, and control surfaces.

Use `../../references/payments-capability-stack.md` and `../../references/security-control-surfaces.md` when the user asks for a market-wide or enterprise-wide view.

## Workflow

1. Identify the company archetype: acquirer, issuer, PSP, gateway, wallet, or hybrid.
2. Map channels, transaction orchestration, identity, data, finance operations, resilience, and partner dependencies.
3. Name the applications, APIs, and data objects inside each layer.
4. Mark which surfaces are internet-facing, payment-critical, data-sensitive, or regulator-sensitive.
5. Highlight crown jewels and chokepoints.

## Output

```markdown
**Capability Map**
| Capability | Typical apps or APIs | Sensitive data or action | Control surface | Failure mode |
|---|---|---|---|---|

**Crown Jewels**
- [Asset and why it matters.]

**Blind Spots**
- [Missing layer, owner, or evidence.]
```

## Boundaries

- Do not present a vendor list as if it were the operating model.
- Do not assume the same capability split for issuers, acquirers, and gateways.
- Do not ignore internal applications just because they are not internet-facing.
