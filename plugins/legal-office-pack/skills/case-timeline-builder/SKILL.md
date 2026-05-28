---
name: case-timeline-builder
description: Build legal matter timelines from petitions, contracts, emails, chats, documents, notes, and client narratives, including dates, event sources, gaps, contradictions, and follow-up questions.
---

# Case Timeline Builder

## Mission

Create a source-aware chronology for legal review.

## Workflow

1. Extract events, dates, actors, documents, and source references.
2. Sort events chronologically.
3. Mark uncertain, missing, or contradictory dates.
4. Identify gaps and follow-up questions.
5. Return timeline plus evidence notes.

## Output

```markdown
**Linha Do Tempo**
| Data | Evento | Fonte | Confianca |
|---|---|---|---|

**Inconsistencias / Lacunas**
- [Issue.]
```

## Boundaries

- Do not invent dates or sources.
- Mark source status for each important event.
