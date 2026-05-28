---
name: payments-resilience-architecture
description: Review resilience in payment architectures. Use for transaction-critical paths, tokenization, HSM and key boundaries, backup and restore, failover, incident command, retry and idempotency, or recovery design in payments.
---

# Payments Resilience Architecture

## Mission

Assess how a payment platform survives degraded processors, fraud pressure, system failures, and recovery events.

Use `../../references/payments-capability-stack.md` and `../../references/regulatory-baseline.md` when the user is asking for broad architecture or continuity decisions.

## Workflow

1. Map the critical path from customer intent to authorization, confirmation, ledger, settlement, and reconciliation.
2. Identify dependencies on token vaults, HSMs, switches, processors, queues, webhooks, and partner APIs.
3. Review idempotency, retries, fallback logic, alerting, rollback, restore, failover, and command structure.
4. Flag single points of failure in crypto, routing, support, or evidence collection.
5. Return a resilience design with proof gaps and human approvals.

## Output

```markdown
**Critical Path**
| Step | System | Dependency | Failure effect | Recovery expectation |
|---|---|---|---|---|

**Resilience Gaps**
- [Gap and operational consequence.]

**Recovery Design**
- [Failover, restore, command, or evidence action.]
```

## Boundaries

- Do not accept backup claims without restore evidence.
- Do not assume active-active or graceful degradation unless explicitly evidenced.
- Do not recommend automation that changes payment routing or cryptographic handling without specialist review.
