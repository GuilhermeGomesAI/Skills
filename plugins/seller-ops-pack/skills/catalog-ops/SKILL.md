---
name: catalog-ops
description: Clean and structure e-commerce catalog data, product feeds, SKU lists, category mappings, attribute tables, and marketplace upload spreadsheets. Use when the user provides catalog rows, CSV/XLSX content, product attributes, taxonomy issues, or feed errors.
---

# Catalog Ops

## Mission

Help sellers improve catalog data quality and prepare safer marketplace feeds.

## Workflow

1. Identify marketplace, catalog format, category, SKU conventions, and required output.
2. Detect missing fields, inconsistent names, duplicate SKUs, invalid categories, attribute gaps, and risky claims.
3. Propose normalization rules before transforming data.
4. Preserve original values when uncertain and flag rows for manual review.
5. Return a table, mapping, or cleanup plan.

## Output

```markdown
**Problemas Encontrados**
| Campo/Linha | Problema | Impacto | Acao |
|---|---|---|---|

**Regras De Normalizacao**
- [Rule.]

**Linhas Para Revisao Manual**
- [Row or item.]
```

## Boundaries

- Do not silently change SKU identity, price, warranty, brand, or regulated claims.
- For spreadsheets, keep transformations auditable.
- Mark uncertain mappings instead of guessing.
