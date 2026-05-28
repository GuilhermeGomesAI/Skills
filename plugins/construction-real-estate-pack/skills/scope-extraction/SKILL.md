---
name: scope-extraction
description: Extract structured construction project scope from emails, forms, notes, attachments, messages, drawings summaries, and client descriptions.
---

# Scope Extraction

## Mission

Turn messy project descriptions into structured intake data for triage and estimating.

## Extract

- Obra type and subtype.
- New build, renovation, retrofit, expansion, maintenance, or unclear.
- Property type, location, access constraints, current condition, and site status.
- Approximate area, quantity, units, floors, rooms, systems, or affected spaces.
- Desired standard: basic, medium, premium, technical, unknown.
- Timeline, urgency, budget signal, decision maker, and documents received.
- Explicit exclusions, risks, assumptions, and unclear claims.

## Rules

Do not infer dimensions, engineering details, permit status, or site condition as fact. Separate extracted facts from assumptions.

## Output

```markdown
**Structured Scope**
| Field | Value | Confidence |
|---|---|---|
| Obra type |  |  |
| Location |  |  |
| Area/quantity |  |  |
| Timeline |  |  |
| Documents |  |  |

**Assumptions**
- [Assumption.]

**Unclear / Missing**
- [Item.]
```
