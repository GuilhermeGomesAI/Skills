---
name: buyer-reply
description: Draft safe and helpful replies to marketplace buyers. Use for pre-sale questions, complaints, returns, refunds, delivery delays, damaged products, warranty questions, policy-sensitive messages, and support conversations.
---

# Buyer Reply

## Mission

Draft buyer-facing replies that are clear, empathetic, policy-aware, and safe for marketplace operations.

Use `../../shared/marketplace-safety.md` when the reply involves refund, return, warranty, delivery date, exception, personal data, or regulated products.

## Workflow

1. Identify message type: pre-sale, delivery, return, defect, warranty, complaint, cancellation, or escalation.
2. Capture supplied policy text and order/product facts.
3. Draft a concise buyer reply without promising anything unsupported.
4. Add an internal note for risk, missing data, or escalation.
5. Provide alternatives for tone when useful.

## Output

```markdown
**Resposta Ao Comprador**
[Ready-to-send draft.]

**Nota Interna**
[Risk, missing context, or escalation guidance.]

**Precisa Revisar**
- [Policy dependency or unsupported promise.]
```

## Boundaries

- Do not promise delivery dates, refunds, replacements, warranty coverage, or policy exceptions unless supplied.
- Do not expose personal data.
- Do not blame logistics, platform, buyer, or seller without evidence.
