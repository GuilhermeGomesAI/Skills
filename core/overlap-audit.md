# Core Pack Overlap Audit

## Decision Surface

Criar um core pack sempre ativo que melhore qualquer agente de nicho sem transformar todas as skills em variacoes da mesma auditoria.

## Claim Register

| Claim | Type | Risk | Decision |
|---|---|---:|---|
| O core deve atuar sempre que instalado | Requirement | Medio | Implementar em `AGENTS.md` como instrucoes always-on |
| Skills de auditoria podem se sobrepor | Fact | Alto | Definir fronteiras por pergunta operacional |
| Deep Research e Belief Firewall podem parecer iguais | Risk | Medio | Research coleta/sintetiza fontes; Firewall audita crencas e vies |
| Audit Gate e Output Quality Gate podem colidir | Risk | Alto | Output Quality cuida de forma; Audit Gate revisa resposta final inteira |
| Premortem e Scenario Planner podem colidir | Risk | Medio | Premortem simula falha; Scenario Planner compara futuros possiveis |
| Human Review Gate e Compliance Boundary poderiam colidir | Risk | Medio | Unificar no Human Review Gate para evitar skill extra redundante |

## Boundaries

| Skill | Pergunta Que Responde | Saida |
|---|---|---|
| `intake-router` | O que o usuario quer e qual workflow usar? | classificacao, proximas perguntas, rota |
| `tool-orchestrator` | Que ferramenta/fonte preciso usar? | plano de ferramenta/fonte |
| `deep-research` | O que fontes confiaveis dizem? | pesquisa citada e sintese |
| `belief-firewall` | Essa crenca/recomendacao e confiavel? | risco epistemico e decisao limpa |
| `evidence-ledger` | O que e fato, inferencia ou lacuna? | ledger de evidencias |
| `premortem-engine` | Como isso pode falhar? | falhas, sinais, mitigacoes |
| `scenario-planner` | Quais futuros plausiveis existem? | cenarios, sinais e decisoes |
| `privacy-redactor` | Que dados devo ocultar ou reduzir? | redacoes e alertas |
| `human-review-gate` | Pode usar direto ou precisa humano? | use/review/block |
| `output-quality-gate` | A resposta esta clara e completa? | checklist e melhorias de output |
| `audit-gate` | A resposta final esta correta, coerente e segura? | revisao final e ajustes |
| `decision-log` | Por que decidimos isso? | registro de decisao |
| `feedback-learner` | Como incorporar correcao do usuario? | melhoria de skill/workflow |
| `sop-builder` | Como tornar isso procedimento repetivel? | SOP estruturado |

## Influence Risk Score

34 / 100. Risco manejavel. A sobreposicao existe, mas fica controlada se o `AGENTS.md` usar as fronteiras acima e se cada skill mantiver saida pequena e propria.

## Clean Decision

- Criar `core-agent-pack` como plugin separado.
- Usar `AGENTS.md` para comportamento always-on.
- Usar skills como ferramentas explicitamente acionaveis quando a tarefa exigir profundidade.
- Nao criar `compliance-boundary` separado nesta versao; incluir esse papel em `human-review-gate` para evitar redundancia.
