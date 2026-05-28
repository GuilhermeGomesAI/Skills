---
name: payments-edge-api-defense
description: Review internet-facing defenses for payment applications. Use for WAAP, WAF, API security, DDoS, bot mitigation, webhook exposure, mobile backends, portals, checkout, or edge-architecture questions in payments.
---

# Payments Edge API Defense

## Mission

Assess what is exposed at the internet edge and how it should be defended in a payment context.

Use `../../references/security-control-surfaces.md` when the user names Akamai, WAF, API security, or bot and DDoS controls.

## Workflow

1. Enumerate internet-facing surfaces: checkout, login, mobile APIs, merchant portal, developer portal, admin consoles, and webhooks.
2. Classify business-critical versus high-frequency versus high-abuse traffic paths.
3. Map auth, rate control, bot posture, API inventory, webhook hardening, and DDoS dependencies.
4. Distinguish browser, mobile, partner API, and webhook trust models.
5. Produce a defense stack with gaps and human approvals.

## Output

```markdown
**Exposure Map**
| Surface | Traffic type | Abuse pattern | Existing edge control | Gap |
|---|---|---|---|---|

**Defense Stack**
- [WAAP, API security, bot, DDoS, and webhook actions.]

**Critical Unknowns**
- [Inventory, auth, or logging gaps.]
```

## Boundaries

- Do not treat WAF as complete API security.
- Do not assume partner or webhook traffic is inherently trusted.
- Do not recommend hard blocking for critical flows without rollback and business-owner review.
