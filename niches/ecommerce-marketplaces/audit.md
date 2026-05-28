# E-commerce E Marketplaces - Audit

## Decision Surface

Avaliar se o `seller-ops-pack` esta pronto como agent pack 360 para uso interno e evolucao rumo a distribuicao por nicho.

## Claim Register

| Claim | Type | Confidence | Notes |
|---|---|---:|---|
| O pack cobre operacao diaria de seller | Fact | Alta | Buyer replies, reviews, catalogo e relatorio estao cobertos. |
| O pack cobre venda e crescimento | Fact | Media | Listing, ads, concorrencia e conversao estao cobertos, mas precisam de testes. |
| O pack tem guardrails suficientes para MVP | Inference | Media | Shared rules e `policy-risk-audit` existem, mas ainda precisam ser testados. |
| O pack esta pronto para clientes externos | Forecast | Baixa | Falta teste em instalacao limpa e exemplos por marketplace. |
| O pack e 360 completo | Inference | Media | A arquitetura cobre o ciclo inteiro, mas ainda faltam SOPs, FAQ e retornos/devolucoes. |

## Contamination Risks

- `Completo demais cedo`: tentar cobrir tudo pode gerar skills superficiais.
- `Policy drift`: regras de marketplace mudam; claims atuais exigem verificacao.
- `Copy sem dados`: usuarios podem pedir anuncios sem especificacoes suficientes.
- `PII leakage`: reviews e mensagens podem conter dados pessoais.
- `Overdiagnosis`: diagnostico de conversao pode parecer causal sem evidencia.

## Premortem

| Failure Cause | Early Signal | Validation Test | Mitigation |
|---|---|---|---|
| Skills geram respostas genericas | Outputs parecem intercambiaveis entre nichos | Testar 10 casos especificos de seller | Exigir entrada e formato por workflow |
| Claims perigosos passam | Garantia/frete/certificacao aparecem sem fonte | Rodar `policy-risk-audit` em outputs sensiveis | Shared safety rules obrigatorias |
| Pack nao instala bem | Usuario nao sabe usar skills | Testar instalacao limpa e prompt inicial | Melhorar `AGENTS.md` e default prompts |
| Diagnosticos viram certeza | Causalidade sem dados | Testar caso de metricas incompletas | Forcar linguagem de hipotese/teste |
| Catalogo quebra dados | Transformacao altera SKU/preco | Usar CSV sintetico com erros | Marcar linhas para revisao manual |

## Clean Decision

- Confiavel agora: arquitetura 360, skill routing, workflows principais e guardrails basicos.
- Plausivel: pack pode atender sellers/agencias apos teste com casos reais ou sinteticos robustos.
- Especulativo: pronto para distribuicao externa sem onboarding.
- Proximo teste: rodar um caso ponta a ponta com anuncio + reviews + mensagens + relatorio + auditoria de risco.
