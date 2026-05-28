---
name: seller-ops
description: Orchestrator for the Seller Ops Pack, a 360 e-commerce and marketplace agent workflow. Use when Codex is asked to help sellers, marketplace operators, agencies, or ecommerce teams and the request may involve listings, buyer replies, reviews, catalog data, reports, conversion, competitors, ads, pricing, inventory, appeals, returns, launches, or marketplace risk.
---

# Seller Ops

## Mission

Route e-commerce and marketplace work to the right specialized skill while preserving facts, policy safety, privacy, and commercial usefulness.

Use `../../AGENTS.md` for niche posture and `../../shared/marketplace-safety.md` for shared risk rules.

## Routing

| User Need | Use Skill |
|---|---|
| Improve title, bullets, description, attributes, search terms | `marketplace-listing` |
| Reply to buyer, complaint, return, delivery issue, pre-sale question | `buyer-reply` |
| Analyze reviews, tickets, NPS, complaints, qualitative feedback | `review-mining` |
| Clean SKU list, feed, spreadsheet, attributes, categories | `catalog-ops` |
| Prepare weekly report, operating snapshot, action plan | `seller-report` |
| Diagnose conversion drop or marketplace performance | `conversion-diagnostics` |
| Compare supplied competitor listings or offers | `competitor-scan` |
| Create campaign/ad copy variants | `ad-copy` |
| Plan campaign structure, audience, budget, tests, and cadence | `ads-campaign-ops` |
| Review price, margin, fees, and promo tradeoffs | `pricing-margin` |
| Plan stock, reorder, shortages, and replenishment actions | `inventory-replenishment` |
| Draft marketplace appeal or account/listing reinstatement | `marketplace-appeal` |
| Handle returns, refunds, disputes, and buyer conflict workflow | `returns-disputes` |
| Plan product launch across listing, inventory, ads, and support | `product-launch-plan` |
| Audit policy, privacy, regulated product, risky claim | `policy-risk-audit` |

## Workflow

1. Identify marketplace, product/category, user objective, and source material.
2. Classify task into one or more specialized workflows.
3. Ask only for missing inputs that block safe progress.
4. Preserve source facts and label assumptions.
5. Apply marketplace safety rules for claims, policies, buyer data, or regulated categories.
6. Return a practical artifact plus review notes.

## Output

```markdown
**Workflow**
[Chosen workflow(s).]

**Output**
[Ready-to-use artifact.]

**Precisa Revisar**
- [Claims, policies, data, or risks.]

**Proximas Acoes**
1. [Action.]
2. [Action.]
3. [Action.]
```

## Boundaries

- Do not invent marketplace policy, legal rules, warranty terms, delivery promises, certifications, competitor facts, prices, or stock levels.
- Do not recommend fake reviews, review manipulation, keyword stuffing, fake urgency, fake scarcity, or deceptive comparisons.
- Do not expose unnecessary customer personal data.
