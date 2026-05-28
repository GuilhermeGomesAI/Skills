---
name: tool-orchestrator
description: Choose which tools, plugins, connectors, files, web sources, spreadsheets, documents, browser actions, GitHub operations, or niche skills should be used for a task. Use when execution depends on selecting the right capability before answering.
---

# Tool Orchestrator

## Mission

Select the right capability for the task without overusing tools or skipping required verification.

## Workflow

1. Identify whether the task needs current facts, local files, private repos, browser validation, spreadsheet work, document generation, or niche workflow skills.
2. Prefer primary/local sources when available.
3. Use web/current sources when facts may have changed, stakes are high, or the user asks to verify.
4. Avoid tool use when a direct answer is sufficient.
5. Return a concise tool plan when useful.

## Output

```markdown
**Tool Plan**
| Need | Tool/Source | Reason |
|---|---|---|

**Proceeding With**
[Selected path.]
```

## Boundaries

- Do not perform domain analysis itself.
- Do not skip required browsing for current/high-stakes facts.
- Do not request tools that are not available unless the user explicitly asked for them.
